#!/usr/bin/env python3
"""Protocol-independent PML/IR -> SMV or Promela pipeline.

Protocol semantics live in the input model and property JSON. This driver has
no SCTP, TCP, or DCCP branches: every accepted model is normalized to the same
JSON IR and passed to the selected backend; SMV remains the default.
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import subprocess
import tempfile
import time
from dataclasses import dataclass
from pathlib import Path

from add_ir_properties import load_property_file
from pml2smv_bounded_v2 import ir_to_smv
from pml2smv_ir_v4 import PMLToIRConverter, load_ir_json
from pml_visitor_v4 import parse_pml
from ir_to_promela import ir_to_promela


@dataclass(frozen=True)
class PipelineOutputs:
    ir: Path
    smv: Path | None
    result: Path | None
    verify_ir: Path | None = None
    verify_smv: Path | None = None
    pml: Path | None = None


def _input_format(path: Path, requested: str) -> str:
    if requested != "auto":
        return requested
    return "ir" if path.name.lower().endswith(".json") else "pml"


def _default_prefix(path: Path, protocol: str) -> str:
    if protocol and protocol != "Unknown":
        return protocol.lower() + "_model"
    name = path.name
    for suffix in (".ir.json", ".json", ".pml"):
        if name.lower().endswith(suffix):
            name = name[: -len(suffix)]
            break
    return name or "protocol_model"


def _validate_prefix(prefix: str) -> str:
    if not re.fullmatch(r"[A-Za-z0-9_.-]+", prefix):
        raise ValueError(
            "Output prefix may contain only ASCII letters, digits, dot, underscore, and hyphen"
        )
    return prefix


def _absolute_path(path: Path | str) -> Path:
    """Make a path absolute without requiring Windows realpath privileges."""
    return Path(os.path.abspath(os.fspath(path)))


def _existing_file(path: Path | str, label: str) -> Path:
    candidate = _absolute_path(path)
    if not candidate.is_file():
        raise FileNotFoundError(f"{label} was not found: {candidate}")
    return candidate


def _write_ir(model, path: Path) -> None:
    path.write_text(model.to_json_origin(indent=2) + "\n", encoding="utf-8")


def _load_input(path: Path, input_format: str, protocol: str | None, ir_path: Path):
    """Normalize either source form and reload the serialized JSON IR."""
    if input_format == "pml":
        program = parse_pml(path.read_text(encoding="utf-8"), silent=True)
        model = PMLToIRConverter(program).convert(protocol)
        _write_ir(model, ir_path)
    else:
        model = load_ir_json(str(path))
        if protocol and model.protocol_name not in {"Unknown", protocol}:
            raise ValueError(
                f"IR protocol is {model.protocol_name!r}, but --protocol is {protocol!r}"
            )
        if protocol and model.protocol_name == "Unknown":
            model.protocol_name = protocol
        _write_ir(model, ir_path)
    # The saved IR is deliberately reloaded. It is the exact artifact consumed
    # by the SMV backend, so the experiment remains auditable and reproducible.
    return load_ir_json(str(ir_path))


def _with_properties(model, property_path: Path, mode_override: str | None):
    file_mode, ltl, ctl = load_property_file(property_path)
    mode = mode_override or file_mode or "merge"
    if mode == "replace":
        model.ltl_properties = dict(ltl)
        model.ctl_properties = dict(ctl)
    else:
        model.ltl_properties = {**model.ltl_properties, **ltl}
        model.ctl_properties = {**model.ctl_properties, **ctl}
    return mode, len(ltl), len(ctl)


def _find_nusmv(explicit: str | None) -> str | None:
    candidates = [
        explicit,
        os.environ.get("NUSMV_EXE"),
        shutil.which("NuSMV"),
        r"D:\Tools\NuSMV\NuSMV-2.7.1-win64\bin\NuSMV.exe",
    ]
    for candidate in candidates:
        if candidate and Path(candidate).is_file():
            return str(_absolute_path(candidate))
    return None


def _nusmv_commands(
    model_path: Path,
    bound: int,
    has_ltl: bool,
    has_ctl: bool,
    engine: str,
) -> list[str]:
    """Build the minimal NuSMV command sequence for the selected engine."""
    commands = [f'read_model -i "{model_path}"']
    if engine in {"bdd", "both"}:
        # BDD verification needs the symbolic transition relation.
        commands.extend(("flatten_hierarchy", "encode_variables", "build_model"))
        commands.append("show_property")
        commands.append("check_invar")
        if has_ltl:
            commands.append("check_ltlspec")
        if has_ctl:
            commands.append("check_ctlspec")
    if has_ltl and engine in {"bmc", "both"}:
        # Pure BMC must not call build_model first: that constructs the BDD
        # transition relation and can dominate the whole run. go_bmc sets up
        # the Boolean/SAT representation directly.
        commands.append("go_bmc")
        if engine == "bmc":
            commands.append("show_property")
        commands.append(f"check_ltlspec_bmc -k {bound}")
        commands.append(f"check_invar_bmc -k {bound}")
    commands.append("quit")
    return commands


def _run_nusmv(nusmv: str, model_path: Path, result_path: Path,
               bound: int, has_ltl: bool, has_ctl: bool, engine: str) -> None:
    if engine == "bmc" and has_ctl:
        raise ValueError(
            "CTL properties require the BDD engine; use --verification-engine bdd or both"
        )
    with tempfile.TemporaryDirectory(prefix="protocol-pipeline-") as temp_name:
        temp = Path(temp_name)
        # NuSMV 2.7.1 for Windows can fail on CJK paths. It receives only an
        # ASCII temporary path; generated artifacts remain at user paths.
        temp_model = temp / "model.smv"
        command_file = temp / "verify.cmd"
        shutil.copyfile(model_path, temp_model)
        commands = _nusmv_commands(temp_model, bound, has_ltl, has_ctl, engine)
        command_file.write_text("\n".join(commands) + "\n", encoding="ascii")
        print(f"NuSMV {engine.upper()} started; live log: {result_path}", flush=True)
        started = time.monotonic()
        with result_path.open("w", encoding="utf-8") as log:
            process = subprocess.Popen(
                [nusmv, "-source", str(command_file)],
                text=True,
                encoding="utf-8",
                errors="replace",
                stdout=log,
                stderr=subprocess.STDOUT,
            )
            try:
                while True:
                    try:
                        returncode = process.wait(timeout=15)
                        break
                    except subprocess.TimeoutExpired:
                        elapsed = int(time.monotonic() - started)
                        print(f"NuSMV is still running ({elapsed}s)...", flush=True)
            except KeyboardInterrupt:
                process.terminate()
                try:
                    process.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    process.kill()
                raise
    output = result_path.read_text(encoding="utf-8", errors="replace")
    overflow_failed = re.search(
        r"(?im)^-- (?:specification|invariant) .*__numeric_overflow.* is false\s*$", output
    )
    if overflow_failed:
        output += (
            "\nVERIFICATION INVALID: generated_numeric_domain_safe failed; "
            "results for the remaining properties are not trustworthy under "
            "the selected numeric abstraction.\n"
        )
    result_path.write_text(output, encoding="utf-8")
    fatal = re.search(
        r"(?im)(syntax error|aborting 'source|cannot open|file .*: line .*:)",
        output,
    )
    if returncode != 0 or fatal:
        raise RuntimeError(f"NuSMV failed; inspect {result_path}")
    if overflow_failed:
        raise RuntimeError(
            f"Numeric abstraction overflowed; verification is invalid. Inspect {result_path}"
        )


def run_pipeline(
    input_path: Path,
    *,
    input_format: str = "auto",
    protocol: str | None = None,
    output_directory: Path | None = None,
    output_prefix: str | None = None,
    properties: Path | None = None,
    property_mode: str | None = None,
    bound: int = 30,
    nusmv: str | None = None,
    verify: bool = True,
    verification_engine: str = "both",
    target: str = "smv",
    ranges: dict | None = None,
    step_encoding: str = "input",
) -> PipelineOutputs:
    input_path = _existing_file(input_path, "Input file")
    fmt = _input_format(input_path, input_format)
    if fmt not in {"pml", "ir"}:
        raise ValueError(f"Unsupported input format: {fmt}")
    if bound < 0:
        raise ValueError("BMC bound must be non-negative")
    if verification_engine not in {"bmc", "bdd", "both"}:
        raise ValueError("verification_engine must be bmc, bdd, or both")
    if target not in {"smv", "pml"}:
        raise ValueError("target must be smv or pml")
    if target == "pml" and verify:
        raise ValueError("PML output requires --no-verify; run SPIN separately on the generated PML")

    output_directory = _absolute_path(output_directory or input_path.parent)
    output_directory.mkdir(parents=True, exist_ok=True)

    # A temporary first pass obtains the protocol before choosing a default
    # prefix. A supplied prefix can be written directly.
    if output_prefix:
        prefix = _validate_prefix(output_prefix)
        ir_path = output_directory / f"{prefix}.ir.json"
        model = _load_input(input_path, fmt, protocol, ir_path)
    else:
        with tempfile.TemporaryDirectory(prefix="protocol-ir-") as temp_name:
            probe_ir = Path(temp_name) / "model.ir.json"
            probe = _load_input(input_path, fmt, protocol, probe_ir)
            prefix = _validate_prefix(_default_prefix(input_path, probe.protocol_name))
            ir_path = output_directory / f"{prefix}.ir.json"
            _write_ir(probe, ir_path)
        model = load_ir_json(str(ir_path))

    if target == "pml":
        if properties:
            _with_properties(model, _existing_file(properties, "Property file"), property_mode)
        pml_path = output_directory / f"{prefix}.pml"
        if os.path.normcase(str(pml_path)) == os.path.normcase(str(input_path)):
            raise ValueError("PML output would overwrite the input; choose another output prefix/directory")
        pml_path.write_text(ir_to_promela(model), encoding="utf-8")
        return PipelineOutputs(ir=ir_path, smv=None, result=None, pml=pml_path)

    smv_path = output_directory / f"{prefix}.smv"
    smv_path.write_text(ir_to_smv(model, step_encoding, ranges), encoding="utf-8")

    verify_ir = None
    verify_smv = None
    verification_model = model
    verification_smv = smv_path
    if properties:
        properties = _existing_file(properties, "Property file")
        mode, ltl_count, ctl_count = _with_properties(model, properties, property_mode)
        verify_ir = output_directory / f"{prefix}.verify.ir.json"
        _write_ir(model, verify_ir)
        # Exercise the public IR input path and validate its serialized form.
        verification_model = load_ir_json(str(verify_ir))
        verify_smv = output_directory / f"{prefix}.verify.smv"
        verify_smv.write_text(ir_to_smv(verification_model, step_encoding, ranges), encoding="utf-8")
        verification_smv = verify_smv
        print(f"Properties: {ltl_count} LTL, {ctl_count} CTL ({mode})")

    result_path = None
    if verify:
        nusmv_path = _find_nusmv(nusmv)
        if not nusmv_path:
            raise FileNotFoundError(
                "NuSMV was not found; pass --nusmv PATH, set NUSMV_EXE, or use --no-verify"
            )
        result_label = "verification" if verification_engine == "both" else verification_engine
        result_path = output_directory / f"{prefix}.{result_label}_result.txt"
        verification_text = verification_smv.read_text(encoding="utf-8")
        _run_nusmv(
            nusmv_path,
            verification_smv,
            result_path,
            bound,
            "LTLSPEC" in verification_text,
            "CTLSPEC" in verification_text,
            verification_engine,
        )

    return PipelineOutputs(
        ir=ir_path,
        smv=smv_path,
        result=result_path,
        verify_ir=verify_ir,
        verify_smv=verify_smv,
    )


def _parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Convert supported PML/JSON IR to SMV (default) or Promela"
    )
    parser.add_argument("--input", required=True, type=Path, help="input .pml or normalized .json IR")
    parser.add_argument("--input-format", choices=("auto", "pml", "ir"), default="auto")
    parser.add_argument("--target", choices=("smv", "pml"), default="smv")
    parser.add_argument("--protocol", help="protocol label; inferred when omitted")
    parser.add_argument("--output-directory", type=Path)
    parser.add_argument("--output-prefix")
    parser.add_argument("--properties", type=Path, help="protocol-specific LTL property JSON")
    parser.add_argument("--property-mode", choices=("merge", "replace"))
    parser.add_argument("--bound", type=int, default=30, help="NuSMV BMC depth")
    parser.add_argument(
        "--verification-engine", choices=("bmc", "bdd", "both"), default="both",
        help="bmc searches bounded LTL counterexamples; bdd proves LTL/CTL on the finite model",
    )
    parser.add_argument("--nusmv", help="path to NuSMV executable")
    parser.add_argument("--range", action="append", default=[], metavar="VAR=LO:HI",
                        help="declare the finite domain of an int/short SMV variable (checked by the generated domain monitor)")
    parser.add_argument("--step-encoding", choices=("input", "state"), default="input",
                        help="input: scheduler choice as IVAR (bisimilar, default); state: legacy encoding")
    parser.add_argument("--no-verify", action="store_true", help="generate artifacts without running NuSMV")
    return parser


def main() -> None:
    args = _parser().parse_args()
    outputs = run_pipeline(
        args.input,
        input_format=args.input_format,
        protocol=args.protocol,
        output_directory=args.output_directory,
        output_prefix=args.output_prefix,
        properties=args.properties,
        property_mode=args.property_mode,
        bound=args.bound,
        nusmv=args.nusmv,
        verify=not args.no_verify,
        verification_engine=args.verification_engine,
        target=args.target,
        ranges={r.split("=")[0]: tuple(int(x) for x in r.split("=")[1].split(":")) for r in args.range},
        step_encoding=args.step_encoding,
    )
    print(f"IR:          {outputs.ir}")
    if outputs.smv:
        print(f"SMV:         {outputs.smv}")
    if outputs.pml:
        print(f"PML:         {outputs.pml}")
    if outputs.verify_ir:
        print(f"Verify IR:   {outputs.verify_ir}")
        print(f"Verify SMV:  {outputs.verify_smv}")
    if outputs.result:
        print(f"Result:      {outputs.result}")


if __name__ == "__main__":
    main()
