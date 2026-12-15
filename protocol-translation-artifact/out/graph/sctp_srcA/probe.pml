/*
 * SCTP nominal association-control abstraction for complete model checking.
 *
 * Assumptions (part of every verification result):
 *   A1. One active opener and one passive opener.
 *   A2. The network is reliable and FIFO; process fairness supplies progress.
 *   A3. At most one abstract DATA chunk per endpoint is outstanding.
 *   A4. Cookie and verification-tag checks have already succeeded.
 *   A5. Retransmission exhaustion, multihoming and congestion control are out
 *       of scope and remain in the detailed/fault model.
 *
 * Four capacity-1 channels intentionally retain two transport stages per
 * direction.  Therefore DATA can still be ahead of a control chunk; the model
 * does not replace the network with an atomic endpoint-to-endpoint handshake.
 */

mtype = { INIT, INIT_ACK, COOKIE_ECHO, COOKIE_ACK,
          DATA, SACK, SHUTDOWN, SHUTDOWN_ACK, SHUTDOWN_COMPLETE };

chan AtoN = [1] of { mtype };
chan NtoA = [1] of { mtype };
chan BtoN = [1] of { mtype };
chan NtoB = [1] of { mtype };

int st[2];

proctype NetworkAB() {
    mtype msg;
    do
    :: AtoN ? msg -> NtoB ! msg
    od
}

proctype NetworkBA() {
    mtype msg;
    do
    :: BtoN ? msg -> NtoA ! msg
    od
}

proctype SCTP(chan snd, rcv; int i; bool is_active) {
    bool outstanding;
    bool data_sent;

CLOSED:
    st[i] = 0;
    outstanding = false;
    data_sent = false;
    if
    :: rcv ? SHUTDOWN_COMPLETE -> goto CLOSED
    :: rcv ? SHUTDOWN_ACK -> snd ! SHUTDOWN_COMPLETE; goto CLOSED
    :: goto CLOSED /* no ASSOCIATE request yet */
    :: !is_active -> goto LISTEN
    :: is_active -> snd ! INIT; goto COOKIE_WAIT
    fi;

LISTEN:
    st[i] = 1;
    if
    :: rcv ? INIT -> snd ! INIT_ACK; goto LISTEN
    :: rcv ? COOKIE_ECHO -> snd ! COOKIE_ACK; goto ESTABLISHED
    :: rcv ? SHUTDOWN_COMPLETE -> goto LISTEN
    :: rcv ? SHUTDOWN_ACK -> snd ! SHUTDOWN_COMPLETE; goto LISTEN
    fi;

COOKIE_WAIT:
    st[i] = 2;
    if
    :: rcv ? INIT_ACK -> snd ! COOKIE_ECHO; goto COOKIE_ECHOED
    :: rcv ? INIT -> snd ! INIT_ACK; goto COOKIE_WAIT
    :: rcv ? SHUTDOWN_COMPLETE -> goto COOKIE_WAIT
    :: rcv ? SHUTDOWN_ACK -> goto COOKIE_WAIT
    fi;

COOKIE_ECHOED:
    st[i] = 4;
    if
    :: rcv ? COOKIE_ACK -> goto ESTABLISHED
    :: rcv ? INIT -> snd ! INIT_ACK; goto COOKIE_ECHOED
    :: rcv ? INIT_ACK -> goto COOKIE_ECHOED
    :: rcv ? SHUTDOWN_COMPLETE -> goto COOKIE_ECHOED
    :: rcv ? SHUTDOWN_ACK -> goto COOKIE_ECHOED
    fi;

ESTABLISHED:
    st[i] = 5;
    do
    :: !data_sent -> snd ! DATA; outstanding = true; data_sent = true
    :: rcv ? DATA -> snd ! SACK
    :: rcv ? SACK -> outstanding = false
    :: skip /* no SHUTDOWN request yet */
    :: !outstanding -> goto SHUTDOWN_PENDING
    :: rcv ? SHUTDOWN -> goto SHUTDOWN_RECEIVED
    od;

SHUTDOWN_PENDING:
    st[i] = 6;
    if
    :: rcv ? SACK -> outstanding = false; goto SHUTDOWN_PENDING
    :: rcv ? DATA -> snd ! SACK; goto SHUTDOWN_PENDING
    :: !outstanding -> snd ! SHUTDOWN; goto SHUTDOWN_SENT
    fi;

SHUTDOWN_SENT:
    st[i] = 7;
    if
    :: rcv ? SHUTDOWN_ACK -> snd ! SHUTDOWN_COMPLETE; goto CLOSED
    :: rcv ? SHUTDOWN -> snd ! SHUTDOWN_ACK; goto SHUTDOWN_ACK_SENT
    /* RFC 9260 section 4: acknowledge DATA without delay. */
    :: rcv ? DATA -> snd ! SACK; goto SHUTDOWN_SENT
    :: rcv ? SACK -> goto SHUTDOWN_SENT
    fi;

SHUTDOWN_RECEIVED:
    st[i] = 8;
    if
    :: rcv ? SACK -> outstanding = false; goto SHUTDOWN_RECEIVED
    :: rcv ? DATA -> snd ! SACK; goto SHUTDOWN_RECEIVED
    :: !outstanding -> snd ! SHUTDOWN_ACK; goto SHUTDOWN_ACK_SENT
    fi;

SHUTDOWN_ACK_SENT:
    st[i] = 9;
    if
    :: rcv ? SHUTDOWN_COMPLETE -> goto CLOSED
    :: rcv ? SHUTDOWN -> snd ! SHUTDOWN_ACK; goto SHUTDOWN_ACK_SENT
    :: rcv ? SHUTDOWN_ACK -> snd ! SHUTDOWN_COMPLETE; goto CLOSED
    fi
}

init {
    atomic {
    run NetworkAB();
    run NetworkBA();
    run SCTP(AtoN, NtoA, 0, true);
    run SCTP(BtoN, NtoB, 1, false)

    }
}


never {
  do
  :: (SCTP[3]@CLOSED || SCTP[3]@LISTEN || SCTP[3]@COOKIE_WAIT || SCTP[3]@COOKIE_ECHOED || SCTP[3]@ESTABLISHED || SCTP[3]@SHUTDOWN_PENDING || SCTP[3]@SHUTDOWN_SENT || SCTP[3]@SHUTDOWN_RECEIVED || SCTP[3]@SHUTDOWN_ACK_SENT || SCTP[4]@CLOSED || SCTP[4]@LISTEN || SCTP[4]@COOKIE_WAIT || SCTP[4]@COOKIE_ECHOED || SCTP[4]@ESTABLISHED || SCTP[4]@SHUTDOWN_PENDING || SCTP[4]@SHUTDOWN_SENT || SCTP[4]@SHUTDOWN_RECEIVED || SCTP[4]@SHUTDOWN_ACK_SENT) -> skip
  :: true
  od
}
