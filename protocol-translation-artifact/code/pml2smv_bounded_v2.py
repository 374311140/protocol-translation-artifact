"""Finite, explicit FIFO translation from normalized PML IR to NuSMV.

Supported IR: buffered multi-field channels over mtype/bit/bool/byte, finite
scalar/array variables, labelled process PCs, guards, assignments, one receive
and one send per edge, Promela else/timeout enabling, constants, LTL, and CTL.

One IR edge is one SMV transition. The frontend must split statement sequences
when an intermediate blocking point needs to remain observable.
"""

from __future__ import annotations

from dataclasses import dataclass
import re
from typing import Any, Mapping


@dataclass(frozen=True)
class Action:
    name: str
    proc: str
    source: str
    target: str
    guard: str | None
    # Per-field SMV expressions.  A receive field is None when it binds a
    # variable and therefore accepts any value of that field's type.
    recv: tuple[str, tuple[str | None, ...]] | None
    send: tuple[str, tuple[str, ...]] | None
    timeout: bool
    assigns: tuple[tuple[str, str], ...]
    is_else: bool = False
    choice_group: str | None = None


class BoundedIRtoSMV:
    def __init__(self, model: Any, step_encoding: str = "input",
                 ranges: Mapping[str, tuple[int, int]] | None = None):
        # "input": step is an IVAR, so SMV states are exactly IR states and the
        #          SMV Kripke structure is bisimilar to the IR transition system
        #          (CTL is preserved).  "state": legacy encoding with step as a
        #          state variable (kept only for comparison experiments).
        if step_encoding not in {"input", "state"}:
            raise ValueError("step_encoding must be 'input' or 'state'")
        self.step_encoding = step_encoding
        # User-declared integer ranges (SMV variable name -> (low, high)) override
        # inference; every range is still guarded by the generated domain check.
        self.range_overrides = dict(ranges or {})
        self.model = model
        self.constants: dict[str, str] = dict(getattr(model, "constants", {}))
        self.capacities: dict[str, int] = {}
        self.channel_types: dict[str, tuple[str, ...]] = {}
        for channel in model.channels:
            details = model.channel_details.get(channel, {})
            capacity = details.get("capacity", 1)
            types = details.get("types", ["mtype"])
            if not isinstance(capacity, int) or capacity < 1:
                raise ValueError(
                    f"{channel}: capacity {capacity} is unsupported; use a positive bounded FIFO"
                )
            if not types or any(kind not in {"mtype", "bit", "bool", "boolean", "byte"}
                                for kind in types):
                raise ValueError(
                    f"{channel}: supported field types are mtype, bit, bool, and byte; got {types}"
                )
            self.capacities[channel] = capacity
            self.channel_types[channel] = tuple(types)
        legacy_entries = [proc.name for proc in model.processes
                          if getattr(proc, "state_entry_assignments", {})]
        if legacy_entries:
            raise ValueError(
                "Legacy IR contains state_entry_assignments for "
                f"{', '.join(legacy_entries)}; regenerate it from PML so entry "
                "statements are represented by ordered IR transitions"
            )
        if not model.mtype:
            raise ValueError("An mtype declaration is required")
        self.actions = self._actions()

    @staticmethod
    def _state(name: str) -> str:
        return f"ST_{name}"

    @staticmethod
    def _truth(value: str) -> str:
        return "TRUE" if str(value).lower() in {"true", "1"} else "FALSE"

    def _expand_constants(self, expression: str) -> str:
        result = str(expression)
        for _ in range(len(self.constants) + 1):
            previous = result
            for name in sorted(self.constants, key=len, reverse=True):
                result = re.sub(rf"\b{re.escape(name)}\b", f"({self.constants[name]})", result)
            if result == previous:
                return result
        unresolved = [name for name in self.constants
                      if re.search(rf"\b{re.escape(name)}\b", result)]
        if unresolved:
            raise ValueError(f"Recursive constants in {expression!r}: {unresolved}")
        return result

    def _array_target(self, target: str, proc: Any | None) -> str:
        match = re.fullmatch(r"([A-Za-z_]\w*)\[([^\]]+)\]", target.strip())
        if not match:
            return target.strip()
        index = self._expand_constants(match.group(2).strip()).strip("() ")
        if proc is not None and index in proc.parameter_vars:
            index = str(proc.parameter_vars[index].get("value"))
        if not re.fullmatch(r"\d+", index):
            raise ValueError(
                f"Cannot statically resolve array target {target!r} in {getattr(proc, 'name', 'global')}"
            )
        return f"{match.group(1)}_{index}"

    def _expr(self, expression: str, proc: Any | None,
              bindings: Mapping[str, str] | None = None) -> str:
        result = self._expand_constants(str(expression).strip())
        bindings = bindings or {}
        for name, message in bindings.items():
            replacement = message[1:] if message.startswith("@") else f"M_{message}"
            result = re.sub(rf"\b{re.escape(name)}\b", replacement, result)
        result = re.sub(
            r"\b([A-Za-z_]\w*)\[([^\]]+)\]",
            lambda match: self._array_target(match.group(0), proc), result
        )
        if proc is not None:
            for name in sorted(proc.local_vars, key=len, reverse=True):
                result = re.sub(rf"\b{re.escape(name)}\b", f"{proc.name}_{name}", result)
        for message in sorted(self.model.mtype, key=len, reverse=True):
            result = re.sub(rf"(?<!M_)\b{re.escape(message)}\b", f"M_{message}", result)
        result = result.replace("&&", " & ").replace("||", " | ")
        result = re.sub(r"(?<![!<>=])==(?![=])", "=", result)
        result = re.sub(r"\btrue\b", "TRUE", result, flags=re.I)
        result = re.sub(r"\bfalse\b", "FALSE", result, flags=re.I)
        result = re.sub(r"\s%\s", " mod ", result)
        return result

    def _resolve_target(self, target: str, proc: Any) -> str:
        resolved = self._array_target(target, proc)
        if resolved in proc.local_vars:
            return f"{proc.name}_{resolved}"
        return resolved

    def _slot(self, channel: str, index: int, field: int) -> str:
        if len(self.channel_types[channel]) == 1:
            return f"{channel}_{index}"
        return f"{channel}_{index}_f{field}"

    def _is_variable(self, text: str, proc: Any) -> bool:
        base = text.strip()
        if base in proc.local_vars:
            return True
        if any(item.get("name") == base.split("[", 1)[0]
               for item in self.model.global_variables):
            return True
        return False

    def _receive_field(self, raw: str, field_type: str, proc: Any,
                       channel: str, field_index: int,
                       assignments: dict[str, str],
                       bindings: dict[str, str]) -> str | None:
        raw = raw.strip()
        eval_match = re.fullmatch(r"eval\((.*)\)", raw)
        if eval_match:
            return self._expr(eval_match.group(1), proc)
        if self._is_variable(raw, proc):
            slot = self._slot(channel, 0, field_index)
            target = self._resolve_target(raw, proc)
            assignments[target] = slot
            if re.fullmatch(r"[A-Za-z_]\w*", raw):
                bindings[raw] = f"@{slot}"
            return None
        return self._expr(raw, proc)

    def _actions(self) -> list[Action]:
        actions: list[Action] = []
        for proc in self.model.processes:
            for transition in proc.transitions:
                receives = [trigger for trigger in transition.triggers
                            if trigger.action_type == "receive"]
                sends = [trigger for trigger in transition.triggers
                         if trigger.action_type == "send"]
                if len(receives) > 1 or len(sends) > 1:
                    raise ValueError(f"{proc.name}: at most one receive and one send per IR edge")
                if receives and sends and receives[0].channel == sends[0].channel:
                    raise ValueError(f"{proc.name}: receive and send on one channel need an intermediate state")
                if len(transition.actions) > 1:
                    raise ValueError(
                        f"{proc.name}:{transition.source}: an IR edge contains multiple effects; "
                        "split them into ordered intermediate states"
                    )

                assignments: dict[str, str] = {}
                bindings: dict[str, str] = {}
                recv = None
                if receives:
                    trigger = receives[0]
                    field_types = self.channel_types[trigger.channel]
                    values = list(trigger.variables or ([] if trigger.message is None
                                                        else [trigger.message]))
                    if len(values) != len(field_types):
                        raise ValueError(
                            f"{trigger.channel}: receive has {len(values)} field(s), "
                            f"channel declares {len(field_types)}"
                        )
                    expected = tuple(
                        self._receive_field(value, field_type, proc, trigger.channel, index,
                                            assignments, bindings)
                        for index, (value, field_type) in enumerate(zip(values, field_types))
                    )
                    recv = (trigger.channel, expected)

                send = None
                if sends:
                    trigger = sends[0]
                    field_types = self.channel_types[trigger.channel]
                    values = list(trigger.messages or ([] if trigger.message is None
                                                       else [trigger.message]))
                    if len(values) != len(field_types):
                        raise ValueError(
                            f"{trigger.channel}: send has {len(values)} field(s), "
                            f"channel declares {len(field_types)}"
                        )
                    send = (trigger.channel, tuple(self._expr(value, proc) for value in values))

                for effect in transition.actions:
                    if not hasattr(effect, "value") or not hasattr(effect, "target"):
                        raise ValueError(f"{proc.name}: expand select/unsupported effect {effect} before SMV")
                    target = self._resolve_target(effect.target, proc)
                    if target in assignments:
                        raise ValueError(f"{proc.name}: duplicate assignment to {target} on one IR edge")
                    assignments[target] = self._expr(effect.value, proc, bindings)

                guard = self._expr(transition.guard, proc, bindings) if transition.guard else None
                actions.append(Action(
                    name=f"ACT_{len(actions)}", proc=proc.name,
                    source=transition.source, target=transition.target,
                    guard=guard, recv=recv, send=send,
                    timeout=transition.is_timeout,
                    assigns=tuple(assignments.items()),
                    is_else=getattr(transition, "is_else", False),
                    choice_group=getattr(transition, "choice_group", None),
                ))
        return actions

    def _base_guard(self, action: Action) -> str:
        terms = [f"{action.proc}_s = {self._state(action.source)}"]
        if action.recv:
            channel, expected = action.recv
            terms.append(f"{channel}_len > 0")
            for field, value in enumerate(expected):
                if value is not None:
                    terms.append(f"{self._slot(channel, 0, field)} = {value}")
        if action.send:
            channel, _ = action.send
            terms.append(f"{channel}_len < {self.capacities[channel]}")
        if action.guard:
            terms.append(f"({action.guard})")
        return " & ".join(terms)

    def _enabled_expr(self, action: Action) -> str:
        base = self._base_guard(action)
        if not action.is_else:
            return base
        if not action.choice_group:
            raise ValueError(f"{action.proc}:{action.source}: else edge has no choice_group")
        siblings = [a for a in self.actions
                    if a.choice_group == action.choice_group and not a.is_else]
        if not siblings:
            return base
        blockers = " | ".join(f"({self._base_guard(a)})" for a in siblings)
        return f"({base}) & !({blockers})"

    def _numeric_bounds(self, var_type: str, texts: list[str]) -> tuple[int, int]:
        if var_type == "bit":
            return 0, 1
        if var_type == "byte":
            return 0, 255
        values: list[int] = []
        for text in texts:
            expanded = self._expand_constants(str(text))
            values.extend(int(v) for v in re.findall(r"(?<![\w])-?\d+", expanded))
        # Larger Promela integer types use an explicit bounded abstraction.
        # Crossing this boundary sets __numeric_overflow and violates the
        # generated property below instead of silently truncating behavior.
        low = min([0] + values)
        high = max([1] + values) + 1
        if var_type in {"unsigned", "pid"}:
            low = max(0, low)
        return low, high

    def _declaration(self, var_type: str, initial: str,
                     texts: list[str]) -> tuple[str, str, tuple[int, int] | None]:
        var_type = var_type.lower()
        initial_expr = self._expr(initial, None)
        if var_type in {"bool", "boolean"}:
            return "boolean", self._truth(initial_expr), None
        if var_type == "mtype":
            if initial_expr in {"0", "FALSE", "false"}:
                initial_expr = "EMPTY"
            enum = "{" + ", ".join(["EMPTY"] + [f"M_{m}" for m in self.model.mtype]) + "}"
            return enum, initial_expr, None
        if var_type in {"bit", "byte", "short", "int", "unsigned", "pid"}:
            low, high = self._numeric_bounds(var_type, [initial] + texts)
            return f"{low}..{high}", initial_expr, (low, high)
        raise ValueError(f"Unsupported finite variable type {var_type!r}")

    def _state_domain(self, var: str) -> list[str] | None:
        for proc in self.model.processes:
            if var == f"{proc.name}_s":
                states = list(proc.states)
                if len(states) == 1:
                    states.append("_DUMMY")
                return [self._state(s) for s in states]
        return None

    def _ltl(self, expression: str) -> str:
        result = self._expr(expression, None)
        # NuSMV parses "X(v) = v" as "X(v = v)", i.e. X TRUE, for non-boolean v.
        # Observe changes with a monitor bit instead: v_chg holds at step i+1 iff v
        # changed between steps i and i+1, so next(v) == v becomes X(!v_chg).
        def stutter(match: re.Match) -> str:
            var = match.group(1)
            if self._state_domain(var) is None:
                raise ValueError(f"next({var}) = {var}: only process state variables are supported")
            self._change_monitors.add(var)
            return f"X(!{var}_chg)"
        result = re.sub(r"\bnext\s*\(\s*(\w+)\s*\)\s*=\s*\1\b", stutter, result)
        if re.search(r"\bnext\s*\([^()]*\)\s*(=|!=|<=|>=|<|>)", result):
            raise ValueError("next(expr) compared with a value is ambiguous in NuSMV LTL; use X(boolean)")
        result = result.replace("[]", "G ").replace("<>", "F ")
        keyword_operators = {
            "always": "G",
            "eventually": "F",
            "next": "X",
            "until": "U",
            "release": "V",
            "implies": "->",
        }
        for keyword, operator in keyword_operators.items():
            result = re.sub(rf"\b{keyword}\b", operator, result, flags=re.I)
        return " ".join(result.split())

    def _ctl(self, expression: str) -> str:
        result = self._expr(expression, None)
        keyword_operators = {
            "all_always": "AG", "all_eventually": "AF", "all_next": "AX",
            "exists_always": "EG", "exists_eventually": "EF", "exists_next": "EX",
        }
        for keyword, operator in keyword_operators.items():
            result = re.sub(rf"\b{keyword}\b", operator, result, flags=re.I)
        return " ".join(result.split())

    def generate(self) -> str:
        self._change_monitors: set[str] = set()
        lines = [
            "-- Generated from normalized IR using explicit bounded FIFO channels.",
            "-- Each IR edge commits atomically; split blocking sequences when interleaving matters.",
            "MODULE main", "VAR"
        ]
        names = [a.name for a in self.actions] + ["IDLE"]
        if self.step_encoding == "input":
            lines[-1] = "IVAR"
            lines.append(f"  step : {{{', '.join(names)}}};")
            lines.append("VAR")
            procs_with_edges = [p.name for p in self.model.processes
                                if any(a.proc == p.name for a in self.actions)]
            # last_proc records which process executed the last step; it is used
            # only to state weak fairness over state variables (see FAIRNESS below).
            lines.append(f"  last_proc : {{{', '.join(['NONE'] + ['P_' + n for n in procs_with_edges])}}};")
        else:
            lines.append(f"  step : {{{', '.join(names)}}};")
        declarations: dict[str, tuple[str, str]] = {}
        bounds: dict[str, tuple[int, int]] = {}
        numeric_types: dict[str, str] = {}

        for channel, capacity in self.capacities.items():
            lines.append(f"  {channel}_len : 0..{capacity};")
            for index in range(capacity):
                for field, field_type in enumerate(self.channel_types[channel]):
                    slot = self._slot(channel, index, field)
                    if field_type == "mtype":
                        enum = ", ".join(["EMPTY"] + [f"M_{msg}" for msg in self.model.mtype])
                        declaration = "{" + enum + "}"
                    elif field_type in {"bool", "boolean"}:
                        declaration = "boolean"
                    elif field_type == "bit":
                        declaration = "0..1"
                    elif field_type == "byte":
                        declaration = "0..255"
                    else:  # guarded by __init__
                        raise ValueError(f"Unsupported channel field type {field_type}")
                    lines.append(f"  {slot} : {declaration};")

        for proc in self.model.processes:
            states = list(proc.states)
            if proc.initial_state not in states:
                raise ValueError(f"{proc.name}: initial state {proc.initial_state!r} is absent from states")
            if len(states) == 1:
                states.append("_DUMMY")
            lines.append(f"  {proc.name}_s : {{{', '.join(self._state(s) for s in states)}}};")
            local_inits = getattr(proc, "local_initial_values", {})
            for name, kind in proc.local_vars.items():
                initial = proc.parameter_vars.get(name, {}).get("value", local_inits.get(name, "0"))
                full_name = f"{proc.name}_{name}"
                token = rf"\b{re.escape(full_name)}\b"
                # Infer a local variable's finite domain only from assignments
                # to that variable and guards that mention it.  Unrelated
                # constants (for example numeric protocol-state encodings)
                # must not inflate every integer in the process.
                texts = [action.guard for action in self.actions
                         if action.proc == proc.name and action.guard
                         and re.search(token, action.guard)]
                texts += [value for action in self.actions
                          for target, value in action.assigns if target == full_name]
                declaration, init_value, numeric = self._declaration(kind, initial, texts)
                declarations[full_name] = (declaration, init_value)
                if numeric:
                    bounds[full_name] = numeric
                    numeric_types[full_name] = kind.lower()

        for info in self.model.global_variables:
            base = info["name"]
            size = info.get("size", 1) if info.get("is_array") else 1
            initial_values = info.get("initial_values", {})
            for index in range(size):
                name = f"{base}_{index}" if info.get("is_array") else base
                initial = initial_values.get(str(index), info.get("initial_value", "0"))
                texts = [value for action in self.actions
                         for target, value in action.assigns if target == name]
                token = rf"\b{re.escape(name)}\b"
                texts += [action.guard for action in self.actions
                          if action.guard and re.search(token, action.guard)]
                declaration, init_value, numeric = self._declaration(
                    info.get("type", "int"), initial, texts
                )
                declarations[name] = (declaration, init_value)
                if numeric:
                    bounds[name] = numeric
                    numeric_types[name] = info.get("type", "int").lower()

        # A plain variable copy must admit the source's entire finite domain.
        # Constants alone miss e.g. before_state[i] = state[i].  Propagate
        # copies to a fixed point so declaration order and copy chains do not
        # matter.  Fixed-width bit/byte targets keep their Promela domains.
        copies = [(target, value) for action in self.actions
                  for target, value in action.assigns]
        copies += [(name, initial) for name, (_, initial) in declarations.items()]
        changed = True
        while changed:
            changed = False
            for target, value in copies:
                source = value.strip().strip("() ")
                if (numeric_types.get(target) not in {"int", "short"}
                        or source not in bounds):
                    continue
                low, high = bounds[target]
                source_low, source_high = bounds[source]
                widened = min(low, source_low), max(high, source_high)
                if widened != bounds[target]:
                    bounds[target] = widened
                    declarations[target] = (f"{widened[0]}..{widened[1]}",
                                            declarations[target][1])
                    changed = True

        for name, (low, high) in self.range_overrides.items():
            if name not in declarations:
                raise ValueError(f"--range names unknown variable {name}")
            if numeric_types.get(name) in {"bit", "byte"}:
                raise ValueError(f"{name}: bit/byte have fixed Promela domains")
            bounds[name] = (int(low), int(high))
            declarations[name] = (f"{int(low)}..{int(high)}", declarations[name][1])
        overflow_checks: list[str] = []
        for action in self.actions:
            for target, value in action.assigns:
                if target not in bounds or numeric_types.get(target) in {"bit", "byte"}:
                    continue
                low, high = bounds[target]
                if re.fullmatch(rf"\(?\s*{re.escape(target)}\s*\+\s*1\s*\)?", value):
                    overflow_checks.append(f"(step = {action.name} & {target} = {high})")
                elif re.fullmatch(rf"\(?\s*{re.escape(target)}\s*-\s*1\s*\)?", value):
                    overflow_checks.append(f"(step = {action.name} & {target} = {low})")
                elif not re.fullmatch(r"\s*\(*\s*-?\d+\s*\)*\s*", value):
                    # General expression (arithmetic, copies of other variables):
                    # flag any value outside the declared domain.
                    overflow_checks.append(
                        f"(step = {action.name} & !(({low}) <= ({value}) & ({value}) <= ({high})))")
                else:
                    constant = int(re.sub(r"[()\s]", "", value))
                    if not low <= constant <= high:
                        raise ValueError(f"{target}: constant {constant} outside declared range {low}..{high}")
        if overflow_checks:
            if "__numeric_overflow" in declarations:
                raise ValueError("Variable name __numeric_overflow is reserved by the SMV backend")
            declarations["__numeric_overflow"] = ("boolean", "FALSE")

        for name, (kind, _) in declarations.items():
            lines.append(f"  {name} : {kind};")
        declared = set(declarations)
        for action in self.actions:
            for target, _ in action.assigns:
                if target not in declared:
                    raise ValueError(f"Assignment to undeclared or unsupported variable {target}")

        lines.append("DEFINE")
        normal = [a for a in self.actions if not a.timeout]
        for action in normal:
            lines.append(f"  enabled_{action.name} := {self._enabled_expr(action)};")
        lines.append("  normal_enabled := " +
                     (" | ".join(f"enabled_{a.name}" for a in normal) or "FALSE") + ";")
        for action in self.actions:
            if action.timeout:
                lines.append(f"  enabled_{action.name} := ({self._enabled_expr(action)}) & !normal_enabled;")
        lines.append("  any_enabled := " +
                     (" | ".join(f"enabled_{a.name}" for a in self.actions) or "FALSE") + ";")
        for proc in self.model.processes:
            owned = [a for a in self.actions if a.proc == proc.name]
            lines.append(f"  enabled_{proc.name} := " +
                         (" | ".join(f"enabled_{a.name}" for a in owned) or "FALSE") + ";")

        # Valid end states (Promela end labels and terminated processes) separate
        # normal termination from deadlock: deadlock := no edge enabled and some
        # process is not at a valid end state (SPIN's "invalid end state").
        ends = []
        for proc in self.model.processes:
            sources = {a.source for a in self.actions if a.proc == proc.name}
            valid = [st for st in proc.states
                     if st.startswith("end") or st not in sources]
            ends.append(f"{proc.name}_s in {{{', '.join(self._state(v) for v in valid)}}}"
                        if valid else "FALSE")
        lines.append("  all_valid_end := " + (" & ".join(ends) or "TRUE") + ";")
        lines.append("  deadlock := !any_enabled & !all_valid_end;")
        if self.step_encoding == "input":
            for action in self.actions:
                lines.append(f"TRANS step = {action.name} -> enabled_{action.name}")
            lines.append("TRANS step = IDLE -> !any_enabled")
            lines.append("ASSIGN init(last_proc) := NONE;")
            lines.append("ASSIGN next(last_proc) := case")
            for proc in self.model.processes:
                owned = [a.name for a in self.actions if a.proc == proc.name]
                if owned:
                    lines.append(f"  step in {{{', '.join(owned)}}} : P_{proc.name};")
            lines.extend(["  TRUE : NONE;", "esac;"])
        else:
            lines.append("ASSIGN")
            lines.append(f"  init(step) := {{{', '.join(names)}}};")
            lines.append(f"  next(step) := {{{', '.join(names)}}};")
            for action in self.actions:
                lines.append(f"INVAR step = {action.name} -> enabled_{action.name}")
            lines.append("INVAR step = IDLE -> !any_enabled")

        for proc in self.model.processes:
            lines.append(f"ASSIGN init({proc.name}_s) := {self._state(proc.initial_state)};")
            lines.append(f"ASSIGN next({proc.name}_s) := case")
            for action in self.actions:
                if action.proc == proc.name:
                    lines.append(f"  step = {action.name} : {self._state(action.target)};")
            lines.extend([f"  TRUE : {proc.name}_s;", "esac;"])

        for name, (_, initial) in declarations.items():
            lines.append(f"ASSIGN init({name}) := {initial};")
            lines.append(f"ASSIGN next({name}) := case")
            if name == "__numeric_overflow":
                lines.append("  __numeric_overflow : TRUE;")
                for condition in overflow_checks:
                    lines.append(f"  {condition} : TRUE;")
                lines.extend(["  TRUE : FALSE;", "esac;"])
                continue
            for action in self.actions:
                for target, value in action.assigns:
                    if target == name:
                        increment = re.fullmatch(rf"\(?\s*{re.escape(name)}\s*\+\s*1\s*\)?", value)
                        decrement = re.fullmatch(rf"\(?\s*{re.escape(name)}\s*-\s*1\s*\)?", value)
                        if name in bounds and numeric_types.get(name) in {"bit", "byte"}:
                            low, high = bounds[name]
                            if increment:
                                value = (f"case {name} = {high} : {low}; "
                                         f"TRUE : {name} + 1; esac")
                            elif decrement:
                                value = (f"case {name} = {low} : {high}; "
                                         f"TRUE : {name} - 1; esac")
                            elif re.search(r"[+*/-]|\bmod\b", value):
                                width = high - low + 1
                                value = (
                                    f"((((({value}) - ({low})) mod {width}) + {width}) "
                                    f"mod {width}) + ({low})"
                                )
                        elif name in bounds and (increment or decrement):
                            low, high = bounds[name]
                            if increment:
                                value = (f"case {name} = {high} : {name}; "
                                         f"TRUE : {name} + 1; esac")
                            else:
                                value = (f"case {name} = {low} : {name}; "
                                         f"TRUE : {name} - 1; esac")
                        elif name in bounds and not re.fullmatch(r"\s*\(*\s*-?\d+\s*\)*\s*", value):
                            # Out-of-domain results keep the old value; the domain
                            # monitor (__numeric_overflow) records the event.
                            low, high = bounds[name]
                            value = (f"case ({low}) <= ({value}) & ({value}) <= ({high}) : {value}; "
                                     f"TRUE : {name}; esac")
                        lines.append(f"  step = {action.name} : {value};")
            lines.extend([f"  TRUE : {name};", "esac;"])

        for channel, capacity in self.capacities.items():
            receives = [a for a in self.actions if a.recv and a.recv[0] == channel]
            sends = [a for a in self.actions if a.send and a.send[0] == channel]
            lines.append(f"ASSIGN init({channel}_len) := 0;")
            lines.append(f"ASSIGN next({channel}_len) := case")
            for action in receives:
                for length in range(1, capacity + 1):
                    lines.append(f"  step = {action.name} & {channel}_len = {length} : {length - 1};")
            for action in sends:
                for length in range(capacity):
                    lines.append(f"  step = {action.name} & {channel}_len = {length} : {length + 1};")
            lines.extend([f"  TRUE : {channel}_len;", "esac;"])
            for index in range(capacity):
                for field, field_type in enumerate(self.channel_types[channel]):
                    slot = self._slot(channel, index, field)
                    empty_value = "EMPTY" if field_type == "mtype" else (
                        "FALSE" if field_type in {"bool", "boolean"} else "0"
                    )
                    lines.append(f"ASSIGN init({slot}) := {empty_value};")
                    lines.append(f"ASSIGN next({slot}) := case")
                    for action in receives:
                        shifted = (self._slot(channel, index + 1, field)
                                   if index + 1 < capacity else empty_value)
                        lines.append(f"  step = {action.name} : {shifted};")
                    for action in sends:
                        send_value = action.send[1][field]
                        lines.append(
                            f"  step = {action.name} & {channel}_len = {index} : {send_value};"
                        )
                    lines.extend([f"  TRUE : {slot};", "esac;"])

        for proc in self.model.processes:
            owned = [a for a in self.actions if a.proc == proc.name]
            if owned and self.step_encoding == "input":
                # Weak fairness (justice): GF(!enabled_P | P moves).  P moves in
                # step i iff last_proc = P in state i+1; since GF b_i <-> GF b_{i+1},
                # this is the same justice constraint stated over state variables.
                lines.append(f"FAIRNESS (!enabled_{proc.name} | last_proc = P_{proc.name})")
            elif owned:
                selected = " | ".join(f"step = {a.name}" for a in owned)
                lines.append(f"FAIRNESS (!enabled_{proc.name} | ({selected}))")

        for prop_name, expression in getattr(self.model, "ltl_properties", {}).items():
            formula = self._ltl(expression)
            body = re.fullmatch(r"\s*G\s*(.*)", formula, re.S)
            if body and not re.search(r"\b(X|F|G|U|V|Y|Z|H|O|S|T)\b|_chg\b", body.group(1)):
                # A pure invariant G p is checked by reachability (INVARSPEC); this is
                # equivalent because every reachable state has a fair continuation.
                lines.append(f"-- LTL property (invariant): {prop_name}")
                lines.append(f"INVARSPEC NAME {prop_name} := {body.group(1)}")
                continue
            lines.append(f"-- LTL property: {prop_name}")
            lines.append(f"LTLSPEC NAME {prop_name} := {formula}")
        for var in sorted(self._change_monitors):
            lines.append(f"-- Observation only: {var}_chg records whether {var} changed in the last step.")
            lines.append(f"VAR {var}_chg : boolean;")
            lines.append(f"ASSIGN init({var}_chg) := FALSE;")
            lines.append(f"ASSIGN next({var}_chg) := next({var}) != {var};")
        for prop_name, expression in getattr(self.model, "ctl_properties", {}).items():
            lines.append(f"-- CTL property: {prop_name}")
            lines.append(f"CTLSPEC NAME {prop_name} := {self._ctl(expression)}")
        if overflow_checks:
            lines.append("-- Generated check for the bounded integer abstraction")
            lines.append(
                "INVARSPEC NAME generated_numeric_domain_safe := !__numeric_overflow"
            )
        return "\n".join(lines) + "\n"


def ir_to_smv(model: Any, step_encoding: str = "input",
              ranges: Mapping[str, tuple[int, int]] | None = None) -> str:
    return BoundedIRtoSMV(model, step_encoding, ranges).generate()
