import json
import unittest

from pml_visitor_v4 import parse_pml
from pml2smv_ir_v4 import PMLToIRConverter, ir_model_from_dict
from pml2smv_bounded_v2 import ir_to_smv


PML = r'''
#define LIMIT 2
mtype = { A, B };
chan q = [2] of { mtype };
byte state[1];

active proctype P() {
    mtype msg;
    byte retry = 0;
    if
    :: retry >= LIMIT -> goto DONE
    :: else -> goto WAIT
    fi;
WAIT:
    q ? msg;
    if
    :: msg == A -> goto DONE
    :: else -> goto WAIT
    fi;
DONE:
    state[0] = 7
}

ltl leaves_wait { [] (state[0] == 1 -> <> (state[0] != 1)) }
'''

SEQUENTIAL_CHANNEL_PML = r'''
mtype = { SYN, ACK };
chan q = [2] of { mtype };

active proctype Relay() {
    mtype msg;
START:
    q ? msg;
    q ! msg;
    q ! ACK;
    goto START
}
'''

SEMANTIC_PREAMBLE = r'''
mtype = { A };
chan q = [1] of { mtype };
'''


class ConverterRegressionTests(unittest.TestCase):
    def setUp(self):
        self.ir = PMLToIRConverter(parse_pml(PML, silent=True)).convert("TEST")

    def test_operator_else_entry_and_terminal_effect_are_preserved(self):
        proc = self.ir.processes[0]
        self.assertTrue(proc.initial_state.startswith("__entry_"))
        self.assertTrue(any(t.guard and ">=" in t.guard for t in proc.transitions))
        self.assertGreaterEqual(sum(t.is_else for t in proc.transitions), 2)
        terminal = [t for t in proc.transitions if t.source == "DONE"]
        self.assertEqual(len(terminal), 1)
        self.assertTrue(terminal[0].target.startswith("__end_"))

    def test_fifo_binding_ltl_and_smv_syntax_shape(self):
        smv = ir_to_smv(self.ir)
        self.assertIn("q_len : 0..2;", smv)
        self.assertIn("q_0", smv)
        self.assertNotIn("M_M_", smv)
        self.assertIn("LTLSPEC NAME leaves_wait", smv)
        self.assertIn("next(state_0) :=", smv)

    def test_promela_word_ltl_operators_are_translated(self):
        self.ir.ltl_properties["word_ops"] = (
            "always (state[0] == 1 implies eventually (state[0] == 7))"
        )
        smv = ir_to_smv(self.ir)
        self.assertIn("LTLSPEC NAME word_ops := G", smv)
        self.assertIn(" -> F ", smv)
        self.assertNotIn("implies", smv)

    def test_next_state_equality_is_expanded_for_nusmv(self):
        proc = self.ir.processes[0]
        var = f"{proc.name}_s"
        self.ir.ltl_properties["stutter"] = f"eventually (next({var}) == {var})"
        smv = ir_to_smv(self.ir)
        line = next(l for l in smv.splitlines() if "LTLSPEC NAME stutter" in l)
        self.assertNotIn(f"X({var}) =", line)
        self.assertIn(f"X(!{var}_chg)", line)
        self.assertIn(f"ASSIGN next({var}_chg) := next({var}) != {var};", smv)

    def test_next_value_comparison_is_rejected(self):
        self.ir.ltl_properties["bad"] = "eventually (next(x) == 1)"
        with self.assertRaises(ValueError):
            ir_to_smv(self.ir)

    def test_json_ir_round_trip_is_stable(self):
        data = json.loads(self.ir.to_json_origin())
        restored = ir_model_from_dict(data)
        self.assertEqual(ir_to_smv(self.ir), ir_to_smv(restored))

    def test_sequential_channel_operations_become_microstates(self):
        ir = PMLToIRConverter(parse_pml(SEQUENTIAL_CHANNEL_PML, silent=True)).convert("RELAY")
        proc = ir.processes[0]
        start_path = [t for t in proc.transitions if t.source == "START" or
                      t.source.startswith("__micro_Relay_")]
        self.assertGreaterEqual(len(start_path), 3)
        self.assertTrue(any(state.startswith("__micro_Relay_") for state in proc.states))
        self.assertTrue(all(len(t.triggers) <= 1 for t in proc.transitions))

        smv = ir_to_smv(ir)
        self.assertIn("Relay_msg", smv)
        self.assertRegex(smv, r"step = ACT_\d+ & q_len = \d+ : Relay_msg;")

    def _convert_body(self, body):
        source = SEMANTIC_PREAMBLE + "\nactive proctype P() {\n" + body + "\n}\n"
        return PMLToIRConverter(parse_pml(source, silent=True)).convert("SEMANTICS")

    def test_assignments_are_sequential_not_simultaneous(self):
        ir = self._convert_body(
            "byte x = 0; byte y = 0; L: x = 1; y = x; goto END; END: skip"
        )
        transitions = ir.processes[0].transitions
        first = next(t for t in transitions if any(
            getattr(a, "target", None) == "x" for a in t.actions
        ))
        second = next(t for t in transitions if any(
            getattr(a, "target", None) == "y" for a in t.actions
        ))
        self.assertEqual(first.target, second.source)
        self.assertEqual(second.actions[0].value, "x")

    def test_prefix_assignment_precedes_guard_and_do_does_not_repeat_it(self):
        guarded = self._convert_body(
            "bool flag = false; A: flag = true; "
            "if :: flag -> goto B :: else -> goto C fi; B: skip; C: skip"
        ).processes[0]
        assignment = next(t for t in guarded.transitions if t.actions)
        guarded_edge = next(t for t in guarded.transitions if t.guard == "flag")
        self.assertEqual(assignment.target, guarded_edge.source)

        loop = self._convert_body(
            "byte cnt = 0; L: cnt++; do :: cnt < 3 -> skip "
            ":: cnt >= 3 -> goto M od; M: skip"
        ).processes[0]
        increments = [t for t in loop.transitions if t.actions and
                      getattr(t.actions[0], "target", None) == "cnt"]
        self.assertEqual(len(increments), 1)
        ready = increments[0].target
        self.assertTrue(any(t.source == ready and t.target == ready for t in loop.transitions))

    def test_unary_not_and_not_equal_remain_choice_guards(self):
        proc = self._convert_body(
            "bool enabled_flag = true; byte x = 0; L: if "
            ":: !enabled_flag -> goto PASSIVE "
            ":: x != 1 -> goto DIFFERENT "
            ":: enabled_flag -> goto ACTIVE fi; "
            "PASSIVE: skip; DIFFERENT: skip; ACTIVE: skip"
        ).processes[0]
        guards = {t.guard for t in proc.transitions if t.source == "L"}
        self.assertIn("!enabled_flag", guards)
        self.assertIn("(x != 1)", guards)
        self.assertIn("enabled_flag", guards)

    def test_byte_uses_promela_domain_and_wraps(self):
        ir = self._convert_body("byte n = 0; L: n = n + 1; goto L")
        smv = ir_to_smv(ir)
        self.assertIn("P_n : 0..255;", smv)
        self.assertIn("P_n = 255 : 0", smv)
        self.assertNotIn("P_n : 0..2;", smv)

        general = self._convert_body("byte n = 0; L: n = n * 2 + 1; goto L")
        general_smv = ir_to_smv(general)
        wrapped = next(line for line in general_smv.splitlines() if "mod 256" in line)
        self.assertEqual(wrapped.count("("), wrapped.count(")"))

    def test_nested_if_uses_separate_control_states(self):
        ir = self._convert_body(
            "byte x = 1; byte y = 1; A: if :: x > 0 -> "
            "if :: y > 0 -> goto B fi fi; B: skip"
        )
        transitions = ir.processes[0].transitions
        outer = next(t for t in transitions if t.guard and "x > 0" in t.guard)
        inner = next(t for t in transitions if t.guard and "y > 0" in t.guard)
        self.assertEqual(outer.target, inner.source)
        self.assertNotEqual(outer.choice_group, inner.choice_group)

    def test_nested_channel_prefix_and_outer_else_groups_are_preserved(self):
        source_a = r'''
        mtype = { SYN, ACK }; chan q = [2] of { mtype };
        active proctype P() {
        L: if :: q ? SYN; if :: q ? ACK -> goto X :: q ! ACK; goto SR fi fi;
        X: skip; SR: skip
        }
        '''
        proc = PMLToIRConverter(parse_pml(source_a, silent=True)).convert("A").processes[0]
        syn = next(t for t in proc.transitions if t.triggers and
                   t.triggers[0].message == "SYN")
        inner = [t for t in proc.transitions if t.source == syn.target]
        self.assertEqual({t.triggers[0].message for t in inner}, {"ACK"})
        self.assertEqual({t.triggers[0].action_type for t in inner}, {"receive", "send"})
        self.assertTrue(all(t.choice_group != syn.choice_group for t in inner))

        source_b = r'''
        mtype = { M }; chan q = [1] of { mtype };
        active proctype P() { bool a=true; bool b=true;
        L: if :: a -> if :: b -> goto X :: else -> goto Y fi
              :: else -> goto Z fi; X:skip; Y:skip; Z:skip }
        '''
        proc = PMLToIRConverter(parse_pml(source_b, silent=True)).convert("B").processes[0]
        outer = [t for t in proc.transitions if t.source == "L"]
        self.assertEqual(len({t.choice_group for t in outer}), 1)
        self.assertEqual(sum(t.is_else for t in outer), 1)
        nested_source = next(t.target for t in outer if not t.is_else)
        self.assertTrue(all(t.choice_group != outer[0].choice_group
                            for t in proc.transitions if t.source == nested_source))

        source_c = r'''
        mtype = { M }; chan q = [1] of { mtype };
        active proctype P() { bool a=true; bool b=true;
        L: if :: a -> goto X :: else -> if :: b -> goto Y fi fi; X:skip; Y:skip }
        '''
        proc = PMLToIRConverter(parse_pml(source_c, silent=True)).convert("C").processes[0]
        outer = [t for t in proc.transitions if t.source == "L"]
        nested_edge = next(t for t in outer if t.is_else)
        self.assertEqual(nested_edge.choice_group,
                         next(t for t in outer if not t.is_else).choice_group)
        self.assertTrue(any(t.source == nested_edge.target and t.guard and "b" in t.guard
                            for t in proc.transitions))

    def test_nested_do_backedge_returns_after_label_prefix(self):
        source = r'''
        mtype = { M }; chan q = [1] of { mtype };
        active proctype P() { bool a=true; bool b=true; bool c=true; byte cnt=0;
        L: cnt++; do :: a -> if :: b -> skip fi :: c -> goto Z od; Z:skip }
        '''
        proc = PMLToIRConverter(parse_pml(source, silent=True)).convert("DO").processes[0]
        prefix = next(t for t in proc.transitions if t.source == "L" and t.actions)
        ready = prefix.target
        nested = next(t.target for t in proc.transitions
                      if t.source == ready and t.guard and "a" in t.guard)
        self.assertTrue(any(t.source == nested and t.target == ready
                            for t in proc.transitions))
        self.assertTrue(any(t.source == ready and t.guard and "c" in t.guard
                            for t in proc.transitions))

    def test_global_integer_bounds_include_guards(self):
        source = SEMANTIC_PREAMBLE + r'''
        int cnt = 0;
        active proctype P() { L: do :: cnt < 5 -> cnt++ :: cnt >= 5 -> goto M od; M:skip }
        '''
        smv = ir_to_smv(PMLToIRConverter(parse_pml(source, silent=True)).convert("GLOBAL"))
        self.assertIn("cnt : 0..6;", smv)

    def test_local_integer_bounds_ignore_unrelated_constants(self):
        source = SEMANTIC_PREAMBLE + r'''
        active proctype P() { int retry = 0; int phase = 0;
        L: phase = 9; if :: retry < 2 -> retry++; goto L :: else -> goto M fi;
        M: skip }
        '''
        smv = ir_to_smv(PMLToIRConverter(parse_pml(source, silent=True)).convert("LOCAL"))
        self.assertIn("P_retry : 0..3;", smv)
        self.assertIn("P_phase : 0..10;", smv)

    def test_history_array_copy_inherits_protocol_state_domain(self):
        source = r'''
        mtype = { MSG }; int state[2]; int before_state[2];
        active proctype P() {
        L: before_state[0] = state[0]; state[0] = 8;
           before_state[1] = state[1]; state[1] = 7; goto L
        }
        '''
        smv = ir_to_smv(PMLToIRConverter(parse_pml(source, silent=True)).convert("HISTORY"))
        self.assertIn("state_0 : 0..9;", smv)
        self.assertIn("before_state_0 : 0..9;", smv)
        self.assertIn("state_1 : 0..8;", smv)
        self.assertIn("before_state_1 : 0..8;", smv)
        self.assertNotIn("before_state_0 : 0..2;", smv)

    def test_numeric_copy_chain_propagates_across_global_and_local_variables(self):
        source = r'''
        mtype = { MSG }; int result;
        active proctype P() {
            int first; int second; int origin;
        L: result = first; first = second; second = origin;
           origin = -4; origin = 8; goto L
        }
        '''
        smv = ir_to_smv(PMLToIRConverter(parse_pml(source, silent=True)).convert("COPIES"))
        for name in ("result", "P_first", "P_second", "P_origin"):
            self.assertIn(f"{name} : -4..9;", smv)

    def test_syntax_errors_are_fatal_even_in_silent_mode(self):
        malformed = SEMANTIC_PREAMBLE + "active proctype P() { L: if :: -> fi }"
        with self.assertRaisesRegex(ValueError, "Promela syntax error"):
            parse_pml(malformed, silent=True)

    def test_multifield_fifo_is_generated_field_by_field(self):
        source = r'''
        mtype = { DATA, ACK };
        chan q = [2] of { mtype, byte };
        active proctype S() { L: q ! DATA, 7; goto M; M: skip }
        active proctype P() {
            mtype kind; byte tag;
        L:  if :: q ? kind, tag -> goto M fi;
        M:  skip
        }
        '''
        ir = PMLToIRConverter(parse_pml(source, silent=True)).convert("MULTI")
        receive = next(
            trigger for process in ir.processes for transition in process.transitions
            for trigger in transition.triggers if trigger.action_type == "receive"
        )
        self.assertEqual(receive.variables, ["kind", "tag"])
        smv = ir_to_smv(ir)
        self.assertIn("q_0_f0 : {EMPTY, M_DATA, M_ACK};", smv)
        self.assertIn("q_0_f1 : 0..255;", smv)
        self.assertRegex(smv, r"step = ACT_\d+ : q_0_f0;")
        self.assertRegex(smv, r"step = ACT_\d+ : q_0_f1;")

    def test_handwritten_ir_must_split_multiple_effects(self):
        data = json.loads(self.ir.to_json_origin())
        transition = next(t for t in data["fsm"][0]["transitions"]
                          if not t.get("trigger") and not t.get("guard"))
        transition["actions"] = [
            {"type": "assign", "target": "retry", "value": "1"},
            {"type": "assign", "target": "retry", "value": "2"},
        ]
        with self.assertRaisesRegex(ValueError, "multiple effects"):
            ir_to_smv(ir_model_from_dict(data))


if __name__ == "__main__":
    unittest.main()


BRANCH_PML = r'''
mtype = { M };
chan c = [1] of { mtype };
byte x = 0;
proctype A() {
S0:
    if
    :: x = 1; goto S1
    :: goto S2
    fi;
S1:
    do
    :: true
    od;
S2:
    do
    :: true
    od
}
init { run A() }
'''

ARITH_PML = r'''
mtype = { M };
chan c = [1] of { mtype };
int x = 0;
active proctype A() {
L:
    do
    :: x < 5 -> x = x * 2 + 1
    :: x >= 5 -> break
    od;
end: skip
}
'''


class RevisionEncodingTests(unittest.TestCase):
    def _ir(self, text):
        return PMLToIRConverter(parse_pml(text, silent=True)).convert("TEST")

    def test_scheduler_choice_is_an_input_variable(self):
        smv = ir_to_smv(self._ir(BRANCH_PML))
        self.assertIn("IVAR\n  step :", smv)
        self.assertNotIn("INVAR step", smv)
        self.assertIn("TRANS step = IDLE -> !any_enabled", smv)
        self.assertIn("last_proc :", smv)
        self.assertIn("deadlock := !any_enabled & !all_valid_end;", smv)

    def test_legacy_state_encoding_is_still_available(self):
        smv = ir_to_smv(self._ir(BRANCH_PML), "state")
        self.assertIn("INVAR step = IDLE -> !any_enabled", smv)
        self.assertNotIn("IVAR", smv)

    def test_general_arithmetic_is_guarded_by_domain_monitor(self):
        smv = ir_to_smv(self._ir(ARITH_PML))
        self.assertIn("__numeric_overflow : boolean;", smv)
        self.assertIn("INVARSPEC NAME generated_numeric_domain_safe := !__numeric_overflow", smv)
        self.assertIn("case (0) <= (((x * 2) + 1))", smv)

    def test_declared_range_overrides_inference(self):
        smv = ir_to_smv(self._ir(ARITH_PML), ranges={"x": (0, 20)})
        self.assertIn("x : 0..20;", smv)
        with self.assertRaises(ValueError):
            ir_to_smv(self._ir(ARITH_PML), ranges={"nope": (0, 1)})
