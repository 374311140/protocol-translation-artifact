/* Generated from normalized IR; internal states are preserved. */
mtype = { DCCP_REQUEST, DCCP_RESPONSE, DCCP_DATA, DCCP_ACK, DCCP_DATAACK, DCCP_CLOSEREQ, DCCP_CLOSE, DCCP_RESET, DCCP_SYNC, DCCP_SYNCACK };
chan AtoN = [1] of { mtype };
chan NtoA = [1] of { mtype };
chan BtoN = [1] of { mtype };
chan NtoB = [1] of { mtype };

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

/* Source instance: DCCP_AtoN */
proctype IRP_1(chan ir_chan_0; chan ir_chan_1; int i) {
    bool I_am_active;
__entry_DCCP:
    true; goto CLOSED;
CLOSED:
    I_am_active = false; goto __choice_DCCP_AtoN_CLOSED_1;
LISTEN:
    if
    :: ir_chan_1?DCCP_REQUEST; goto __micro_DCCP_AtoN_4_0
    :: timeout -> goto CLOSED
    fi;
REQUEST:
    I_am_active = true; goto __choice_DCCP_AtoN_REQUEST_5;
RESPOND:
    I_am_active = false; goto __choice_DCCP_AtoN_RESPOND_9;
PARTOPEN:
    do
    :: ir_chan_1?DCCP_DATA; goto __micro_DCCP_AtoN_19_0
    :: ir_chan_1?DCCP_DATAACK; goto __micro_DCCP_AtoN_20_0
    :: ir_chan_0!DCCP_DATAACK
    :: timeout -> goto CLOSED
    :: ir_chan_1?DCCP_CLOSEREQ; goto __micro_DCCP_AtoN_23_0
    :: ir_chan_1?DCCP_CLOSE; goto __micro_DCCP_AtoN_24_0
    :: ir_chan_1?DCCP_ACK; goto OPEN
    od;
OPEN:
    do
    :: ir_chan_0!DCCP_DATA
    :: ir_chan_0!DCCP_DATAACK
    :: ir_chan_1?DCCP_ACK
    :: ir_chan_1?DCCP_DATA
    :: ir_chan_1?DCCP_DATAACK
    :: (I_am_active == true) -> goto __micro_DCCP_AtoN_31_0
    :: ir_chan_1?DCCP_CLOSE; goto __micro_DCCP_AtoN_32_0
    :: (I_am_active == true) -> goto __micro_DCCP_AtoN_33_0
    :: ir_chan_1?DCCP_CLOSEREQ; goto __micro_DCCP_AtoN_34_0
    :: true -> goto CLOSED
    od;
CLOSEREQ:
    if
    :: ir_chan_1?DCCP_CLOSE; goto __micro_DCCP_AtoN_36_0
    :: ir_chan_1?DCCP_RESET; goto TIMEWAIT
    :: timeout -> goto CLOSED
    fi;
CLOSING:
    if
    :: ir_chan_1?DCCP_RESET; goto TIMEWAIT
    :: timeout -> goto CLOSED
    fi;
TIMEWAIT:
    true; goto CLOSED;
__nested_if_DCCP_3:
    if
    :: ir_chan_0!DCCP_RESET; goto __nested_join_DCCP_4
    :: true -> goto __nested_join_DCCP_4
    fi;
__nested_join_DCCP_4:
    true; goto CLOSED;
__choice_DCCP_AtoN_CLOSED_1:
    if
    :: true -> goto LISTEN
    :: ir_chan_0!DCCP_REQUEST; goto REQUEST
    fi;
__choice_DCCP_AtoN_REQUEST_5:
    if
    :: ir_chan_1?DCCP_RESPONSE; goto __micro_DCCP_AtoN_7_0
    :: ir_chan_1?DCCP_RESET; goto CLOSED
    :: ir_chan_1?DCCP_SYNC; goto __micro_DCCP_AtoN_9_0
    :: timeout -> goto CLOSED
    fi;
__choice_DCCP_AtoN_RESPOND_9:
    do
    :: ir_chan_1?DCCP_ACK; goto OPEN
    :: ir_chan_1?DCCP_DATAACK; goto OPEN
    :: timeout -> goto __nested_if_DCCP_3
    :: ir_chan_0!DCCP_DATA
    od;
__micro_DCCP_AtoN_4_0:
    ir_chan_0!DCCP_RESPONSE; goto RESPOND;
__micro_DCCP_AtoN_7_0:
    ir_chan_0!DCCP_ACK; goto PARTOPEN;
__micro_DCCP_AtoN_9_0:
    ir_chan_0!DCCP_RESET; goto CLOSED;
__micro_DCCP_AtoN_19_0:
    ir_chan_0!DCCP_ACK; goto OPEN;
__micro_DCCP_AtoN_20_0:
    ir_chan_0!DCCP_ACK; goto OPEN;
__micro_DCCP_AtoN_23_0:
    ir_chan_0!DCCP_CLOSE; goto CLOSING;
__micro_DCCP_AtoN_24_0:
    ir_chan_0!DCCP_RESET; goto CLOSED;
__micro_DCCP_AtoN_31_0:
    ir_chan_0!DCCP_CLOSEREQ; goto CLOSEREQ;
__micro_DCCP_AtoN_32_0:
    ir_chan_0!DCCP_RESET; goto CLOSED;
__micro_DCCP_AtoN_33_0:
    ir_chan_0!DCCP_CLOSE; goto CLOSING;
__micro_DCCP_AtoN_34_0:
    ir_chan_0!DCCP_CLOSE; goto CLOSING;
__micro_DCCP_AtoN_36_0:
    ir_chan_0!DCCP_RESET; goto CLOSED;
ir_finished: skip
}

init {
    atomic {
        run IRP_0(AtoN, NtoB, BtoN, NtoA); /* Network */
        run IRP_1(AtoN, NtoA, 0); /* DCCP_AtoN */
        run IRP_1(BtoN, NtoB, 1); /* DCCP_BtoN */
    }
}

never {
  do
  :: (IRP_1[2]@CLOSED || IRP_1[2]@LISTEN || IRP_1[2]@REQUEST || IRP_1[2]@RESPOND || IRP_1[2]@PARTOPEN || IRP_1[2]@OPEN || IRP_1[2]@CLOSEREQ || IRP_1[2]@CLOSING || IRP_1[2]@TIMEWAIT || IRP_1[3]@CLOSED || IRP_1[3]@LISTEN || IRP_1[3]@REQUEST || IRP_1[3]@RESPOND || IRP_1[3]@PARTOPEN || IRP_1[3]@OPEN || IRP_1[3]@CLOSEREQ || IRP_1[3]@CLOSING || IRP_1[3]@TIMEWAIT) -> skip
  :: true
  od
}
