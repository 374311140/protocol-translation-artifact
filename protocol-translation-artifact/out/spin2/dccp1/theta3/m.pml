/* DCCP model, repaired against RFC 4340 Section 8.5 (packet processing pseudocode).
   Changes relative to the reference model (dccp_original_paper_reconstructed.pml):
   F1 Network: tail-drop when the destination queue is full (DCCP runs over an unreliable
      datagram service), so the forwarder never holds a packet forever.
   F2 Every waiting state consumes every packet type; unexpected packets are answered as in
      RFC 4340 Section 8.5 instead of being left at the queue head.
        - Reset received                         -> tear down (Step 9)
        - Close received                         -> Reset, tear down (Step 14)
        - Sync received                          -> SyncAck (Step 15)
        - Request/Response unexpected            -> Sync, drop (Step 7)
        - LISTEN, non-Request, non-Reset         -> Reset(No Connection) (Step 4)
        - REQUEST, non-Response, non-Reset       -> Reset(Packet Error) (Step 5)
        - RESPOND, retransmitted Request         -> Response again (Step 11)
        - RESPOND, CloseReq (from the closing side) -> Close, CLOSING (Step 13)
        - PARTOPEN, retransmitted Response       -> Ack again (Step 12)
        - CLOSEREQ: Data/DataAck/Ack dropped     (the CLOSEREQ repair)
   F3 REQUEST, CLOSEREQ and CLOSING may retransmit Request, CloseReq and Close
      (RFC 4340 Sections 8.1.1 and 8.3), and RESPOND may expire and abort with Reset;
      these per-endpoint timers are abstracted as nondeterministic choices.
   The timeout branches, the I_am_active convention and theta1-theta6 are unchanged.  */
mtype = { DCCP_REQUEST,
          DCCP_RESPONSE,
          DCCP_DATA,
          DCCP_ACK,
          DCCP_DATAACK,
          DCCP_CLOSEREQ,
          DCCP_CLOSE,
          DCCP_RESET,
          DCCP_SYNC,
          DCCP_SYNCACK };

chan AtoN = [1] of { mtype };
chan NtoA = [1] of { mtype };
chan BtoN = [1] of { mtype };
chan NtoB = [1] of { mtype };

/* F1: forward, or drop when the destination queue is full */
proctype Network() {
    mtype msg;
    do
    :: AtoN ? msg ->
       if
       :: NtoB ! msg;
       :: else -> skip;
       fi
    :: BtoN ? msg ->
       if
       :: NtoA ! msg;
       :: else -> skip;
       fi
    od
}

proctype DCCP(chan snd, rcv; int i) {
    bool I_am_active;
CLOSED:
    I_am_active = false;
    if
    :: goto LISTEN;                               /* passive open */
    :: snd ! DCCP_REQUEST; goto REQUEST;          /* active open  */
    fi
LISTEN:
    if
    :: rcv ? DCCP_REQUEST -> snd ! DCCP_RESPONSE; goto RESPOND;
    :: rcv ? DCCP_RESET -> goto LISTEN;                         /* Step 4: drop Reset */
    :: rcv ? DCCP_RESPONSE -> snd ! DCCP_RESET; goto LISTEN;    /* Step 4: Reset(No Connection) */
    :: rcv ? DCCP_DATA -> snd ! DCCP_RESET; goto LISTEN;
    :: rcv ? DCCP_ACK -> snd ! DCCP_RESET; goto LISTEN;
    :: rcv ? DCCP_DATAACK -> snd ! DCCP_RESET; goto LISTEN;
    :: rcv ? DCCP_CLOSEREQ -> snd ! DCCP_RESET; goto LISTEN;
    :: rcv ? DCCP_CLOSE -> snd ! DCCP_RESET; goto LISTEN;
    :: rcv ? DCCP_SYNC -> snd ! DCCP_RESET; goto LISTEN;
    :: rcv ? DCCP_SYNCACK -> snd ! DCCP_RESET; goto LISTEN;
    :: timeout -> goto CLOSED;
    fi
REQUEST:
    I_am_active = true;
    if
    :: rcv ? DCCP_RESPONSE -> snd ! DCCP_ACK; goto PARTOPEN;
    :: rcv ? DCCP_RESET -> goto CLOSED;
    :: rcv ? DCCP_SYNC -> snd ! DCCP_RESET; goto CLOSED;
    :: rcv ? DCCP_REQUEST -> snd ! DCCP_RESET; goto REQUEST;     /* Step 5: Reset(Packet Error) */
    :: rcv ? DCCP_DATA -> snd ! DCCP_RESET; goto REQUEST;
    :: rcv ? DCCP_ACK -> snd ! DCCP_RESET; goto REQUEST;
    :: rcv ? DCCP_DATAACK -> snd ! DCCP_RESET; goto REQUEST;
    :: rcv ? DCCP_CLOSEREQ -> snd ! DCCP_RESET; goto REQUEST;
    :: rcv ? DCCP_CLOSE -> snd ! DCCP_RESET; goto REQUEST;
    :: rcv ? DCCP_SYNCACK -> snd ! DCCP_RESET; goto REQUEST;
    :: snd ! DCCP_REQUEST; goto REQUEST;                 /* Section 8.1.1: retransmit Request */
    :: timeout -> goto CLOSED;
    fi
RESPOND:
    I_am_active = false;
    do
    :: rcv ? DCCP_ACK -> goto OPEN;
    :: rcv ? DCCP_DATAACK -> goto OPEN;
    :: rcv ? DCCP_REQUEST -> snd ! DCCP_RESPONSE;       /* Step 11 */
    :: rcv ? DCCP_DATA -> snd ! DCCP_SYNC;              /* Step 7  */
    :: rcv ? DCCP_RESPONSE -> snd ! DCCP_SYNC;          /* Step 7  */
    :: rcv ? DCCP_CLOSEREQ -> snd ! DCCP_CLOSE; goto CLOSING;   /* Step 13 */
    :: rcv ? DCCP_CLOSE -> snd ! DCCP_RESET; goto CLOSED;   /* Step 14 */
    :: rcv ? DCCP_RESET -> goto CLOSED;                 /* Step 9  */
    :: rcv ? DCCP_SYNC -> snd ! DCCP_SYNCACK;           /* Step 15 */
    :: rcv ? DCCP_SYNCACK -> skip;
    :: timeout ->
       if
       :: snd ! DCCP_RESET;
       :: skip;
       fi
       goto CLOSED;
    :: snd ! DCCP_DATA;
    :: snd ! DCCP_RESET; goto CLOSED;                   /* RESPOND timer expiry */
    od
PARTOPEN:
    do
    :: rcv ? DCCP_DATA -> snd ! DCCP_ACK; goto OPEN;
    :: rcv ? DCCP_DATAACK -> snd ! DCCP_ACK; goto OPEN;
    :: snd ! DCCP_DATAACK;
    :: timeout -> goto CLOSED;
    :: rcv ? DCCP_CLOSEREQ -> snd ! DCCP_CLOSE; goto CLOSING;
    :: rcv ? DCCP_CLOSE -> snd ! DCCP_RESET; goto CLOSED;
    :: rcv ? DCCP_ACK -> goto OPEN;
    :: rcv ? DCCP_RESPONSE -> snd ! DCCP_ACK;           /* Step 12 */
    :: rcv ? DCCP_REQUEST -> snd ! DCCP_SYNC;           /* Step 7  */
    :: rcv ? DCCP_RESET -> goto CLOSED;                 /* Step 9  */
    :: rcv ? DCCP_SYNC -> snd ! DCCP_SYNCACK; goto OPEN;    /* Steps 12, 15 */
    :: rcv ? DCCP_SYNCACK -> goto OPEN;                 /* Step 12 */
    od
OPEN:
    do
    :: snd ! DCCP_DATA;
    :: snd ! DCCP_DATAACK;
    :: rcv ? DCCP_ACK;
    :: rcv ? DCCP_DATA;
    :: rcv ? DCCP_DATAACK;
    :: I_am_active == true -> snd ! DCCP_CLOSEREQ; goto CLOSEREQ;
    :: rcv ? DCCP_CLOSE -> snd ! DCCP_RESET; goto CLOSED;
    :: I_am_active == true -> snd ! DCCP_CLOSE; goto CLOSING;
    :: rcv ? DCCP_CLOSEREQ -> snd ! DCCP_CLOSE; goto CLOSING;
    :: goto CLOSED;
    :: rcv ? DCCP_REQUEST -> snd ! DCCP_SYNC;           /* Step 7  */
    :: rcv ? DCCP_RESPONSE -> snd ! DCCP_SYNC;          /* Step 7  */
    :: rcv ? DCCP_RESET -> goto CLOSED;                 /* Step 9  */
    :: rcv ? DCCP_SYNC -> snd ! DCCP_SYNCACK;           /* Step 15 */
    :: rcv ? DCCP_SYNCACK;
    od
CLOSEREQ:
    do
    :: rcv ? DCCP_CLOSE -> snd ! DCCP_RESET; goto CLOSED;
    :: rcv ? DCCP_RESET -> goto TIMEWAIT;
    :: rcv ? DCCP_DATA;                                 /* CLOSEREQ repair */
    :: rcv ? DCCP_DATAACK;
    :: rcv ? DCCP_ACK;
    :: rcv ? DCCP_CLOSEREQ;
    :: rcv ? DCCP_REQUEST -> snd ! DCCP_SYNC;           /* Step 7  */
    :: rcv ? DCCP_RESPONSE -> snd ! DCCP_SYNC;
    :: rcv ? DCCP_SYNC -> snd ! DCCP_SYNCACK;           /* Step 15 */
    :: rcv ? DCCP_SYNCACK;
    :: snd ! DCCP_CLOSEREQ;                             /* Section 8.3: retransmit CloseReq */
    :: timeout -> goto CLOSED;
    od
CLOSING:
    do
    :: rcv ? DCCP_RESET -> goto TIMEWAIT;
    :: rcv ? DCCP_CLOSE -> snd ! DCCP_RESET; goto CLOSED;   /* Step 14 */
    :: rcv ? DCCP_DATA;
    :: rcv ? DCCP_DATAACK;
    :: rcv ? DCCP_ACK;
    :: rcv ? DCCP_CLOSEREQ;
    :: rcv ? DCCP_REQUEST -> snd ! DCCP_SYNC;           /* Step 7  */
    :: rcv ? DCCP_RESPONSE -> snd ! DCCP_SYNC;
    :: rcv ? DCCP_SYNC -> snd ! DCCP_SYNCACK;           /* Step 15 */
    :: rcv ? DCCP_SYNCACK;
    :: snd ! DCCP_CLOSE;                                /* Section 8.3: retransmit Close */
    :: timeout -> goto CLOSED;
    od
TIMEWAIT:
    skip;
    goto CLOSED;
}

init {
    atomic {
    run Network();
    run DCCP(AtoN, NtoA, 0);
    run DCCP(BtoN, NtoB, 1);

    }
}

ltl theta3 { [] !(DCCP[2]@CLOSEREQ && DCCP[3]@CLOSEREQ) }
