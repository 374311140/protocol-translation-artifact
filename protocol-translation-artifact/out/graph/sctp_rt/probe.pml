/* Generated from normalized IR; internal states are preserved. */
mtype = { INIT, INIT_ACK, COOKIE_ECHO, COOKIE_ACK, DATA, SACK, SHUTDOWN, SHUTDOWN_ACK, SHUTDOWN_COMPLETE };
chan AtoN = [1] of { mtype };
chan NtoA = [1] of { mtype };
chan BtoN = [1] of { mtype };
chan NtoB = [1] of { mtype };
int st[2];

/* Source instance: NetworkAB */
proctype IRP_0(chan ir_chan_0; chan ir_chan_1) {
    mtype msg;
__entry_NetworkAB:
    ir_chan_0?msg; goto __micro_NetworkAB_0_0;
__micro_NetworkAB_0_0:
    ir_chan_1!msg; goto __entry_NetworkAB;
ir_finished: skip
}

/* Source instance: SCTP_AtoN */
proctype IRP_1(chan ir_chan_0; chan ir_chan_1; int i; bool is_active) {
    bool outstanding;
    bool data_sent;
__entry_SCTP:
    true; goto CLOSED;
CLOSED:
    st[i] = 0; goto __micro_SCTP_AtoN_1_0;
LISTEN:
    st[i] = 1; goto __choice_SCTP_AtoN_LISTEN_6;
COOKIE_WAIT:
    st[i] = 2; goto __choice_SCTP_AtoN_COOKIE_WAIT_10;
COOKIE_ECHOED:
    st[i] = 4; goto __choice_SCTP_AtoN_COOKIE_ECHOED_14;
ESTABLISHED:
    st[i] = 5; goto __choice_SCTP_AtoN_ESTABLISHED_19;
SHUTDOWN_PENDING:
    st[i] = 6; goto __choice_SCTP_AtoN_SHUTDOWN_PENDING_25;
SHUTDOWN_SENT:
    st[i] = 7; goto __choice_SCTP_AtoN_SHUTDOWN_SENT_28;
SHUTDOWN_RECEIVED:
    st[i] = 8; goto __choice_SCTP_AtoN_SHUTDOWN_RECEIVED_32;
SHUTDOWN_ACK_SENT:
    st[i] = 9; goto __choice_SCTP_AtoN_SHUTDOWN_ACK_SENT_35;
__choice_SCTP_AtoN_CLOSED_1:
    if
    :: ir_chan_0?SHUTDOWN_COMPLETE; goto CLOSED
    :: ir_chan_0?SHUTDOWN_ACK; goto __micro_SCTP_AtoN_3_0
    :: true -> goto CLOSED
    :: !is_active -> goto LISTEN
    :: is_active -> goto __micro_SCTP_AtoN_6_0
    fi;
__choice_SCTP_AtoN_LISTEN_6:
    if
    :: ir_chan_0?INIT; goto __micro_SCTP_AtoN_8_0
    :: ir_chan_0?COOKIE_ECHO; goto __micro_SCTP_AtoN_9_0
    :: ir_chan_0?SHUTDOWN_COMPLETE; goto LISTEN
    :: ir_chan_0?SHUTDOWN_ACK; goto __micro_SCTP_AtoN_11_0
    fi;
__choice_SCTP_AtoN_COOKIE_WAIT_10:
    if
    :: ir_chan_0?INIT_ACK; goto __micro_SCTP_AtoN_13_0
    :: ir_chan_0?INIT; goto __micro_SCTP_AtoN_14_0
    :: ir_chan_0?SHUTDOWN_COMPLETE; goto COOKIE_WAIT
    :: ir_chan_0?SHUTDOWN_ACK; goto COOKIE_WAIT
    fi;
__choice_SCTP_AtoN_COOKIE_ECHOED_14:
    if
    :: ir_chan_0?COOKIE_ACK; goto ESTABLISHED
    :: ir_chan_0?INIT; goto __micro_SCTP_AtoN_19_0
    :: ir_chan_0?INIT_ACK; goto COOKIE_ECHOED
    :: ir_chan_0?SHUTDOWN_COMPLETE; goto COOKIE_ECHOED
    :: ir_chan_0?SHUTDOWN_ACK; goto COOKIE_ECHOED
    fi;
__choice_SCTP_AtoN_ESTABLISHED_19:
    do
    :: !data_sent -> goto __micro_SCTP_AtoN_24_0
    :: ir_chan_0?DATA; goto __micro_SCTP_AtoN_25_0
    :: ir_chan_0?SACK; goto __micro_SCTP_AtoN_26_0
    :: true -> skip
    :: !outstanding -> goto SHUTDOWN_PENDING
    :: ir_chan_0?SHUTDOWN; goto SHUTDOWN_RECEIVED
    od;
__choice_SCTP_AtoN_SHUTDOWN_PENDING_25:
    if
    :: ir_chan_0?SACK; goto __micro_SCTP_AtoN_31_0
    :: ir_chan_0?DATA; goto __micro_SCTP_AtoN_32_0
    :: !outstanding -> goto __micro_SCTP_AtoN_33_0
    fi;
__choice_SCTP_AtoN_SHUTDOWN_SENT_28:
    if
    :: ir_chan_0?SHUTDOWN_ACK; goto __micro_SCTP_AtoN_35_0
    :: ir_chan_0?SHUTDOWN; goto __micro_SCTP_AtoN_36_0
    :: ir_chan_0?DATA; goto __micro_SCTP_AtoN_37_0
    :: ir_chan_0?SACK; goto SHUTDOWN_SENT
    fi;
__choice_SCTP_AtoN_SHUTDOWN_RECEIVED_32:
    if
    :: ir_chan_0?SACK; goto __micro_SCTP_AtoN_40_0
    :: ir_chan_0?DATA; goto __micro_SCTP_AtoN_41_0
    :: !outstanding -> goto __micro_SCTP_AtoN_42_0
    fi;
__choice_SCTP_AtoN_SHUTDOWN_ACK_SENT_35:
    if
    :: ir_chan_0?SHUTDOWN_COMPLETE; goto CLOSED
    :: ir_chan_0?SHUTDOWN; goto __micro_SCTP_AtoN_45_0
    :: ir_chan_0?SHUTDOWN_ACK; goto __micro_SCTP_AtoN_46_0
    fi;
__micro_SCTP_AtoN_1_0:
    outstanding = false; goto __micro_SCTP_AtoN_1_1;
__micro_SCTP_AtoN_1_1:
    data_sent = false; goto __choice_SCTP_AtoN_CLOSED_1;
__micro_SCTP_AtoN_3_0:
    ir_chan_1!SHUTDOWN_COMPLETE; goto CLOSED;
__micro_SCTP_AtoN_6_0:
    ir_chan_1!INIT; goto COOKIE_WAIT;
__micro_SCTP_AtoN_8_0:
    ir_chan_1!INIT_ACK; goto LISTEN;
__micro_SCTP_AtoN_9_0:
    ir_chan_1!COOKIE_ACK; goto ESTABLISHED;
__micro_SCTP_AtoN_11_0:
    ir_chan_1!SHUTDOWN_COMPLETE; goto LISTEN;
__micro_SCTP_AtoN_13_0:
    ir_chan_1!COOKIE_ECHO; goto COOKIE_ECHOED;
__micro_SCTP_AtoN_14_0:
    ir_chan_1!INIT_ACK; goto COOKIE_WAIT;
__micro_SCTP_AtoN_19_0:
    ir_chan_1!INIT_ACK; goto COOKIE_ECHOED;
__micro_SCTP_AtoN_24_0:
    ir_chan_1!DATA; goto __micro_SCTP_AtoN_24_1;
__micro_SCTP_AtoN_24_1:
    outstanding = true; goto __micro_SCTP_AtoN_24_2;
__micro_SCTP_AtoN_24_2:
    data_sent = true; goto __choice_SCTP_AtoN_ESTABLISHED_19;
__micro_SCTP_AtoN_25_0:
    ir_chan_1!SACK; goto __choice_SCTP_AtoN_ESTABLISHED_19;
__micro_SCTP_AtoN_26_0:
    outstanding = false; goto __choice_SCTP_AtoN_ESTABLISHED_19;
__micro_SCTP_AtoN_31_0:
    outstanding = false; goto SHUTDOWN_PENDING;
__micro_SCTP_AtoN_32_0:
    ir_chan_1!SACK; goto SHUTDOWN_PENDING;
__micro_SCTP_AtoN_33_0:
    ir_chan_1!SHUTDOWN; goto SHUTDOWN_SENT;
__micro_SCTP_AtoN_35_0:
    ir_chan_1!SHUTDOWN_COMPLETE; goto CLOSED;
__micro_SCTP_AtoN_36_0:
    ir_chan_1!SHUTDOWN_ACK; goto SHUTDOWN_ACK_SENT;
__micro_SCTP_AtoN_37_0:
    ir_chan_1!SACK; goto SHUTDOWN_SENT;
__micro_SCTP_AtoN_40_0:
    outstanding = false; goto SHUTDOWN_RECEIVED;
__micro_SCTP_AtoN_41_0:
    ir_chan_1!SACK; goto SHUTDOWN_RECEIVED;
__micro_SCTP_AtoN_42_0:
    ir_chan_1!SHUTDOWN_ACK; goto SHUTDOWN_ACK_SENT;
__micro_SCTP_AtoN_45_0:
    ir_chan_1!SHUTDOWN_ACK; goto SHUTDOWN_ACK_SENT;
__micro_SCTP_AtoN_46_0:
    ir_chan_1!SHUTDOWN_COMPLETE; goto CLOSED;
ir_finished: skip
}

init {
    atomic {
        run IRP_0(AtoN, NtoB); /* NetworkAB */
        run IRP_0(BtoN, NtoA); /* NetworkBA */
        run IRP_1(NtoA, AtoN, 0, true); /* SCTP_AtoN */
        run IRP_1(NtoB, BtoN, 1, false); /* SCTP_BtoN */
    }
}

never {
  do
  :: (IRP_1[3]@CLOSED || IRP_1[3]@LISTEN || IRP_1[3]@COOKIE_WAIT || IRP_1[3]@COOKIE_ECHOED || IRP_1[3]@ESTABLISHED || IRP_1[3]@SHUTDOWN_PENDING || IRP_1[3]@SHUTDOWN_SENT || IRP_1[3]@SHUTDOWN_RECEIVED || IRP_1[3]@SHUTDOWN_ACK_SENT || IRP_1[4]@CLOSED || IRP_1[4]@LISTEN || IRP_1[4]@COOKIE_WAIT || IRP_1[4]@COOKIE_ECHOED || IRP_1[4]@ESTABLISHED || IRP_1[4]@SHUTDOWN_PENDING || IRP_1[4]@SHUTDOWN_SENT || IRP_1[4]@SHUTDOWN_RECEIVED || IRP_1[4]@SHUTDOWN_ACK_SENT) -> skip
  :: true
  od
}
