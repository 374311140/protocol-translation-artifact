import json
import tempfile
import unittest
from pathlib import Path

from protocol_pipeline import _nusmv_commands, run_pipeline


PML = r'''
mtype = { HELLO, ACK };
chan q = [2] of { mtype };
byte state[1];

active proctype Demo() {
START:
    q ! HELLO;
    goto DONE;
DONE:
    state[0] = 1
}

ltl reaches_done { [] (state[0] == 0 -> <> (state[0] == 1)) }
'''


class GenericPipelineTests(unittest.TestCase):
    def test_pure_bmc_does_not_build_bdd_model(self):
        commands = _nusmv_commands(
            Path("model.smv"), 30, has_ltl=True, has_ctl=False, engine="bmc"
        )

        self.assertEqual(commands[0], 'read_model -i "model.smv"')
        self.assertIn("go_bmc", commands)
        self.assertIn("check_ltlspec_bmc -k 30", commands)
        self.assertNotIn("flatten_hierarchy", commands)
        self.assertNotIn("encode_variables", commands)
        self.assertNotIn("build_model", commands)

    def test_pml_and_saved_ir_use_identical_backend(self):
        with tempfile.TemporaryDirectory() as name:
            root = Path(name)
            source = root / "model.pml"
            source.write_text(PML, encoding="utf-8")

            first = run_pipeline(
                source, protocol="DEMO", output_directory=root,
                output_prefix="from_pml", verify=False,
            )
            second = run_pipeline(
                first.ir, input_format="ir", protocol="DEMO",
                output_directory=root, output_prefix="from_ir", verify=False,
            )

            self.assertEqual(
                first.smv.read_text(encoding="utf-8"),
                second.smv.read_text(encoding="utf-8"),
            )

    def test_property_json_is_protocol_data(self):
        with tempfile.TemporaryDirectory() as name:
            root = Path(name)
            source = root / "model.pml"
            source.write_text(PML, encoding="utf-8")
            properties = root / "properties.json"
            properties.write_text(json.dumps({
                "mode": "replace",
                "properties": {"safe": "[] (state[0] <= 1)"},
            }), encoding="utf-8")

            outputs = run_pipeline(
                source, protocol="DEMO", output_directory=root,
                output_prefix="with_props", properties=properties, verify=False,
            )

            self.assertIsNotNone(outputs.verify_ir)
            self.assertIn("INVARSPEC NAME safe", outputs.verify_smv.read_text(encoding="utf-8"))
            self.assertNotIn(
                "LTLSPEC NAME reaches_done",
                outputs.verify_smv.read_text(encoding="utf-8"),
            )

    def test_ctl_properties_are_serialized_and_emitted(self):
        with tempfile.TemporaryDirectory() as name:
            root = Path(name)
            source = root / "model.pml"
            source.write_text(PML, encoding="utf-8")
            properties = root / "properties.json"
            properties.write_text(json.dumps({
                "mode": "replace",
                "ltl_properties": {"safe": "[] (state[0] <= 1)"},
                "ctl_properties": {"reachable": "EF (state[0] == 1)"},
            }), encoding="utf-8")

            outputs = run_pipeline(
                source, protocol="DEMO", output_directory=root,
                output_prefix="with_ctl", properties=properties, verify=False,
            )
            text = outputs.verify_smv.read_text(encoding="utf-8")
            self.assertIn("INVARSPEC NAME safe", text)
            self.assertIn("CTLSPEC NAME reachable", text)


if __name__ == "__main__":
    unittest.main()
