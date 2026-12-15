from pathlib import Path
import tempfile
import unittest

from ir_to_promela import ir_to_promela
from pml_visitor_v4 import parse_pml
from pml2smv_ir_v4 import PMLToIRConverter, ir_model_from_dict
from protocol_pipeline import run_pipeline


def convert(source):
    return PMLToIRConverter(parse_pml(source, silent=True)).convert("TEST")


class PromelaBackendTests(unittest.TestCase):
    def test_shared_template_keeps_parameters_and_actual_channels(self):
        model = convert("""
            mtype = { MSG }; chan a = [2] of {mtype}; chan b = [2] of {mtype};
            byte state[2];
            proctype Peer(chan q; byte i) { L: q!MSG; state[i] = 1 }
            init { run Peer(a,0); run Peer(b,1) }
        """)
        text = ir_to_promela(model)
        self.assertEqual(text.count("proctype "), 1)
        self.assertIn("run IRP_0(a, 0)", text)
        self.assertIn("run IRP_0(b, 1)", text)
        restored = parse_pml(text, silent=True)
        self.assertEqual(len(restored.processes), 2)

    def test_protocol_constants_are_not_inferred_as_parameters(self):
        model = convert("""
            mtype = { MSG }; byte state[2];
            active proctype A() { state[0] = 1 }
            active proctype B() { state[1] = 1 }
        """)
        text = ir_to_promela(model)
        self.assertEqual(text.count("proctype "), 2)
        self.assertIn("state[0] = 1", text)
        self.assertIn("state[1] = 1", text)

    def test_multifield_receive_and_assignment_order_survive(self):
        model = convert("""
            mtype = { MSG }; chan q = [2] of {mtype,byte};
            byte x; byte y;
            active proctype P() { byte n; L: q?MSG,n; x=1; y=x }
        """)
        text = ir_to_promela(model)
        self.assertIn("of { mtype, byte }", text)
        self.assertLess(text.index("?MSG, n"), text.index("x = 1"))
        self.assertLess(text.index("x = 1"), text.index("y = x"))
        restored = convert(text)
        self.assertEqual(restored.channel_details["q"]["capacity"], 2)

    def test_terminal_state_cannot_fall_into_next_label(self):
        model = ir_model_from_dict({
            "mtype": ["MSG"], "channels": [], "fsm": [{
                "role": "P", "initialstate": "DONE", "states": ["DONE", "OTHER"],
                "transitions": [{"from": "OTHER", "to": "OTHER", "guard": ["false"]}]
            }]
        })
        text = ir_to_promela(model)
        self.assertIn("DONE:\n    goto ir_finished;\nOTHER:", text)
        self.assertIn("do\n    :: false -> skip\n    od", text)

    def test_else_uses_sibling_executability_including_receive(self):
        model = ir_model_from_dict({
            "mtype": ["MSG"], "channels": [{"name": "q", "buffer": 1, "types": ["mtype"]}],
            "fsm": [{"role": "P", "initialstate": "L", "states": ["L", "DONE"],
                     "transitions": [
                         {"from": "L", "to": "L", "choice_group": "g",
                          "trigger": [{"type": "recv", "channel": "q", "messages": ["MSG"]}]},
                         {"from": "L", "to": "DONE", "choice_group": "g", "else": True}]}]
        })
        text = ir_to_promela(model)
        self.assertIn(":: ir_chan_0?MSG", text)
        self.assertIn(":: !((ir_chan_0?[MSG]))", text)
        self.assertNotIn(":: true;", text)

    def test_rejects_unsplit_edges_and_ctl(self):
        model = convert("mtype={MSG}; active proctype P() { byte x; L:x=1 }")
        edge = next(e for e in model.processes[0].transitions if e.actions)
        edge.guard = "true"
        with self.assertRaisesRegex(ValueError, "normalized edges"):
            ir_to_promela(model)
        edge.guard = None
        model.ctl_properties["reach"] = "EF true"
        with self.assertRaisesRegex(ValueError, "CTL"):
            ir_to_promela(model)

    def test_reparsed_choice_does_not_lose_complement_or_false_guard(self):
        original = convert("""mtype={MSG}; active proctype P(){
            L: if :: true -> goto GOOD :: else -> goto BAD fi;
            GOOD: do :: false -> skip od;
            BAD: do :: false -> skip od
        }""")
        restored = convert(ir_to_promela(original)).processes[0]
        guards = [edge.guard for edge in restored.transitions if edge.source == 'L']
        self.assertTrue(any(guard and '!' in guard for guard in guards))
        self.assertTrue(any(edge.guard == 'False' for edge in restored.transitions))

    def test_pml_and_ir_pipeline_use_same_promela_backend(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "source.pml"
            source.write_text("mtype={MSG}; byte x; active proctype P(){L:x=1}", encoding="utf-8")
            first = run_pipeline(source, output_directory=root, output_prefix="first",
                                 target="pml", verify=False)
            second = run_pipeline(first.ir, output_directory=root, output_prefix="second",
                                  target="pml", verify=False)
            self.assertEqual(first.pml.read_text(), second.pml.read_text())
            self.assertIsNone(first.smv)
            self.assertFalse((root / "first.smv").exists())
            with self.assertRaisesRegex(ValueError, "SPIN separately"):
                run_pipeline(source, target="pml")
            with self.assertRaisesRegex(ValueError, "overwrite"):
                run_pipeline(source, output_directory=root, output_prefix="source",
                             target="pml", verify=False)


if __name__ == "__main__":
    unittest.main()
