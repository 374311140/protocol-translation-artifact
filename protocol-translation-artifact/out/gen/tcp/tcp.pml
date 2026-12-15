/* Generated from normalized IR; internal states are preserved. */
#define ClosedState (0)
#define ListenState (1)
#define SynSentState (2)
#define SynRecState (3)
#define EstState (4)
#define FinW1State (5)
#define CloseWaitState (6)
#define FinW2State (7)
#define ClosingState (8)
#define LastAckState (9)
#define TimeWaitState (10)
#define EndState (-1)
#define leftConnecting (((state[0] == ListenState) && (state[1] == SynSentState)))
#define leftEstablished ((state[0] == EstState))
#define rightEstablished ((state[1] == EstState))
#define leftClosed ((state[0] == ClosedState))
mtype = { SYN, FIN, ACK, ABORT, CLOSE, RST, OPEN };
chan AtoN = [1] of { mtype };
chan NtoA = [1] of { mtype };
chan BtoN = [1] of { mtype };
chan NtoB = [1] of { mtype };
int state[2];

/* Source instance: Network */
proctype IRP_0(chan ir_chan_0; chan ir_chan_1; chan ir_chan_2; chan ir_chan_3) {
    mtype msg;
__entry_Network:
    if
    :: ir_chan_0?msg; goto __nested_if_Network_1
    :: ir_chan_2?msg; goto __nested_if_Network_2
    fi;
__nested_if_Network_1:
    ir_chan_1!msg; goto __entry_Network;
__nested_if_Network_2:
    ir_chan_3!msg; goto __entry_Network;
ir_finished: skip
}

/* Source instance: TCP_AtoN */
proctype IRP_1(chan ir_chan_0; chan ir_chan_1; int i) {
__entry_TCP:
    true; goto CLOSED;
CLOSED:
    state[i] = ClosedState; goto __choice_TCP_AtoN_CLOSED_1;
LISTEN:
    state[i] = ListenState; goto __choice_TCP_AtoN_LISTEN_3;
SYN_SENT:
    state[i] = SynSentState; goto __choice_TCP_AtoN_SYN_SENT_5;
SYN_RECEIVED:
    state[i] = SynRecState; goto __micro_TCP_AtoN_13_0;
ESTABLISHED:
    state[i] = EstState; goto __choice_TCP_AtoN_ESTABLISHED_11;
FIN_WAIT_1:
    state[i] = FinW1State; goto __choice_TCP_AtoN_FIN_WAIT_1_13;
CLOSE_WAIT:
    state[i] = CloseWaitState; goto __micro_TCP_AtoN_20_0;
FIN_WAIT_2:
    state[i] = FinW2State; goto __micro_TCP_AtoN_21_0;
CLOSING:
    state[i] = ClosingState; goto __micro_TCP_AtoN_22_0;
LAST_ACK:
    state[i] = LastAckState; goto __micro_TCP_AtoN_23_0;
TIME_WAIT:
    state[i] = TimeWaitState; goto CLOSED;
end:
    state[i] = EndState; goto __end_TCP;
__nested_if_TCP_3:
    if
    :: ir_chan_1?ACK; goto __micro_TCP_AtoN_9_0
    :: ir_chan_0!ACK; goto SYN_RECEIVED
    fi;
__end_TCP:
    goto ir_finished;
__choice_TCP_AtoN_CLOSED_1:
    if
    :: true -> goto LISTEN
    :: ir_chan_0!SYN; goto SYN_SENT
    fi;
__choice_TCP_AtoN_LISTEN_3:
    if
    :: ir_chan_1?SYN; goto __micro_TCP_AtoN_5_0
    :: timeout -> goto CLOSED
    fi;
__choice_TCP_AtoN_SYN_SENT_5:
    if
    :: ir_chan_1?SYN; goto __nested_if_TCP_3
    :: ir_chan_1?ACK; goto __micro_TCP_AtoN_11_0
    :: timeout -> goto CLOSED
    fi;
__choice_TCP_AtoN_ESTABLISHED_11:
    if
    :: ir_chan_0!FIN; goto FIN_WAIT_1
    :: ir_chan_1?FIN; goto __micro_TCP_AtoN_16_0
    fi;
__choice_TCP_AtoN_FIN_WAIT_1_13:
    if
    :: ir_chan_1?FIN; goto __micro_TCP_AtoN_18_0
    :: ir_chan_1?ACK; goto FIN_WAIT_2
    fi;
__micro_TCP_AtoN_5_0:
    ir_chan_0!SYN; goto __micro_TCP_AtoN_5_1;
__micro_TCP_AtoN_5_1:
    ir_chan_0!ACK; goto SYN_RECEIVED;
__micro_TCP_AtoN_9_0:
    ir_chan_0!ACK; goto ESTABLISHED;
__micro_TCP_AtoN_11_0:
    ir_chan_1?SYN; goto __micro_TCP_AtoN_11_1;
__micro_TCP_AtoN_11_1:
    ir_chan_0!ACK; goto ESTABLISHED;
__micro_TCP_AtoN_13_0:
    ir_chan_1?ACK; goto ESTABLISHED;
__micro_TCP_AtoN_16_0:
    ir_chan_0!ACK; goto CLOSE_WAIT;
__micro_TCP_AtoN_18_0:
    ir_chan_0!ACK; goto CLOSING;
__micro_TCP_AtoN_20_0:
    ir_chan_0!FIN; goto LAST_ACK;
__micro_TCP_AtoN_21_0:
    ir_chan_1?FIN; goto __micro_TCP_AtoN_21_1;
__micro_TCP_AtoN_21_1:
    ir_chan_0!ACK; goto TIME_WAIT;
__micro_TCP_AtoN_22_0:
    ir_chan_1?ACK; goto TIME_WAIT;
__micro_TCP_AtoN_23_0:
    ir_chan_1?ACK; goto CLOSED;
ir_finished: skip
}

init {
    atomic {
        state[0] = ClosedState;
        state[1] = ClosedState;
        run IRP_0(AtoN, NtoB, BtoN, NtoA); /* Network */
        run IRP_1(AtoN, NtoA, 0); /* TCP_AtoN */
        run IRP_1(BtoN, NtoB, 1); /* TCP_BtoN */
    }
}
ltl phi1 { [] ( leftClosed -> !rightEstablished ) }
ltl phi2 { ( ([] ( <> ( state[0] == 1 && state[1] == 2 ) ) ) 
		-> ( <> ( state[0] == 4 ) ) ) }
ltl phi3 { !(<> ((([] (state[0] == SynSentState))   ||
                 ([] (state[0] == SynRecState))    ||
                 ([] (state[0] == EstState))       ||
                 ([] (state[0] == FinW1State))     ||
                 ([] (state[0] == CloseWaitState)) ||
                 ([] (state[0] == FinW2State))     ||
                 ([] (state[0] == ClosingState))   ||
                 ([] (state[0] == LastAckState))   ||
                 ([] (state[0] == TimeWaitState)))
                &&
                (([] (state[1] == SynSentState))   ||
                 ([] (state[1] == SynRecState))    ||
                 ([] (state[1] == EstState))       ||
                 ([] (state[1] == FinW1State))     ||
                 ([] (state[1] == CloseWaitState)) ||
                 ([] (state[1] == FinW2State))     ||
                 ([] (state[1] == ClosingState))   ||
                 ([] (state[1] == LastAckState))   ||
                 ([] (state[1] == TimeWaitState))))) }
ltl phi4 { [] (
		(state[0] == SynRecState)
			-> (
				<> (
					(state[0] == EstState   || 
					 state[0] == FinW1State ||
					 state[0] == ClosedState)
				)
			)
		) }
ltl phi3_fixed { ([] (<> (state[0] == ClosedState || state[0] == ListenState)))
    &&
    ([] (<> (state[1] == ClosedState || state[1] == ListenState))) }
