#define rand	pan_rand
#define pthread_equal(a,b)	((a)==(b))
#if defined(HAS_CODE) && defined(VERBOSE)
	#ifdef BFS_PAR
		bfs_printf("Pr: %d Tr: %d\n", II, t->forw);
	#else
		cpu_printf("Pr: %d Tr: %d\n", II, t->forw);
	#endif
#endif
	switch (t->forw) {
	default: Uerror("bad forward move");
	case 0:	/* if without executable clauses */
		continue;
	case 1: /* generic 'goto' or 'skip' */
		IfNotBlocked
		_m = 3; goto P999;
	case 2: /* generic 'else' */
		IfNotBlocked
		if (trpt->o_pm&1) continue;
		_m = 3; goto P999;

		 /* PROC :init: */
	case 3: // STATE 1 - model.pml:133 - [(run NetworkAB())] (0:0:0 - 0)
		IfNotBlocked
		reached[3][1] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 2 - model.pml:134 - [(run NetworkBA())] (0:0:0 - 0)
		IfNotBlocked
		reached[3][2] = 1;
		if (!(addproc(II, 1, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 3 - model.pml:135 - [(run SCTP(AtoN,NtoA,0,1))] (0:0:0 - 0)
		IfNotBlocked
		reached[3][3] = 1;
		if (!(addproc(II, 1, 2, now.AtoN, now.NtoA, 0, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 4 - model.pml:136 - [(run SCTP(BtoN,NtoB,1,0))] (0:0:0 - 0)
		IfNotBlocked
		reached[3][4] = 1;
		if (!(addproc(II, 1, 2, now.BtoN, now.NtoB, 1, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 6 - model.pml:139 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[3][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC SCTP */
	case 8: // STATE 1 - model.pml:46 - [st[i] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][1] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 0;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 9: // STATE 2 - model.pml:47 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][2] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 3 - model.pml:48 - [data_sent = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][3] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->data_sent);
		((P2 *)_this)->data_sent = 0;
#ifdef VAR_RANGES
		logval("SCTP:data_sent", ((int)((P2 *)_this)->data_sent));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 11: // STATE 4 - model.pml:50 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[2][4] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 12: // STATE 6 - model.pml:51 - [rcv?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[2][6] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (2 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 13: // STATE 7 - model.pml:51 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[2][7] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 14: // STATE 10 - model.pml:53 - [(!(is_active))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][10] = 1;
		if (!( !(((int)((P2 *)_this)->is_active))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 15: // STATE 12 - model.pml:54 - [(is_active)] (0:0:0 - 0)
		IfNotBlocked
		reached[2][12] = 1;
		if (!(((int)((P2 *)_this)->is_active)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 16: // STATE 13 - model.pml:54 - [snd!INIT] (0:0:0 - 0)
		IfNotBlocked
		reached[2][13] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 9, 1);
		_m = 2; goto P999; /* 0 */
	case 17: // STATE 17 - model.pml:58 - [st[i] = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[2][17] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 1;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 18: // STATE 18 - model.pml:60 - [rcv?INIT] (0:0:0 - 0)
		reached[2][18] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (9 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 19: // STATE 19 - model.pml:60 - [snd!INIT_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][19] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 20: // STATE 21 - model.pml:61 - [rcv?COOKIE_ECHO] (0:0:0 - 0)
		reached[2][21] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (7 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 21: // STATE 22 - model.pml:61 - [snd!COOKIE_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][22] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 6, 1);
		_m = 2; goto P999; /* 0 */
	case 22: // STATE 24 - model.pml:62 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[2][24] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 23: // STATE 26 - model.pml:63 - [rcv?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[2][26] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (2 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 24: // STATE 27 - model.pml:63 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[2][27] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 25: // STATE 31 - model.pml:67 - [st[i] = 2] (0:0:1 - 0)
		IfNotBlocked
		reached[2][31] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 2;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 26: // STATE 32 - model.pml:69 - [rcv?INIT_ACK] (0:0:0 - 0)
		reached[2][32] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (8 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 27: // STATE 33 - model.pml:69 - [snd!COOKIE_ECHO] (0:0:0 - 0)
		IfNotBlocked
		reached[2][33] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 7, 1);
		_m = 2; goto P999; /* 0 */
	case 28: // STATE 35 - model.pml:70 - [rcv?INIT] (0:0:0 - 0)
		reached[2][35] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (9 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 29: // STATE 36 - model.pml:70 - [snd!INIT_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][36] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 30: // STATE 38 - model.pml:71 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[2][38] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 31: // STATE 40 - model.pml:72 - [rcv?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[2][40] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (2 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 32: // STATE 44 - model.pml:76 - [st[i] = 4] (0:0:1 - 0)
		IfNotBlocked
		reached[2][44] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 4;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 33: // STATE 45 - model.pml:78 - [rcv?COOKIE_ACK] (0:0:0 - 0)
		reached[2][45] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (6 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 34: // STATE 47 - model.pml:79 - [rcv?INIT] (0:0:0 - 0)
		reached[2][47] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (9 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 35: // STATE 48 - model.pml:79 - [snd!INIT_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][48] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 36: // STATE 50 - model.pml:80 - [rcv?INIT_ACK] (0:0:0 - 0)
		reached[2][50] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (8 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 37: // STATE 52 - model.pml:81 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[2][52] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 38: // STATE 54 - model.pml:82 - [rcv?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[2][54] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (2 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 39: // STATE 58 - model.pml:86 - [st[i] = 5] (0:0:1 - 0)
		IfNotBlocked
		reached[2][58] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 5;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 40: // STATE 59 - model.pml:88 - [(!(data_sent))] (0:0:1 - 0)
		IfNotBlocked
		reached[2][59] = 1;
		if (!( !(((int)((P2 *)_this)->data_sent))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 41: // STATE 60 - model.pml:88 - [snd!DATA] (0:0:0 - 0)
		IfNotBlocked
		reached[2][60] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 42: // STATE 61 - model.pml:88 - [outstanding = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[2][61] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 1;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 43: // STATE 62 - model.pml:88 - [data_sent = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[2][62] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->data_sent);
		((P2 *)_this)->data_sent = 1;
#ifdef VAR_RANGES
		logval("SCTP:data_sent", ((int)((P2 *)_this)->data_sent));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 44: // STATE 63 - model.pml:89 - [rcv?DATA] (0:0:0 - 0)
		reached[2][63] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 45: // STATE 64 - model.pml:89 - [snd!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][64] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 46: // STATE 65 - model.pml:90 - [rcv?SACK] (0:0:0 - 0)
		reached[2][65] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (4 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 47: // STATE 66 - model.pml:90 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][66] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 48: // STATE 68 - model.pml:92 - [(!(outstanding))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][68] = 1;
		if (!( !(((int)((P2 *)_this)->outstanding))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 49: // STATE 70 - model.pml:93 - [rcv?SHUTDOWN] (0:0:0 - 0)
		reached[2][70] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (3 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 50: // STATE 75 - model.pml:97 - [st[i] = 6] (0:0:1 - 0)
		IfNotBlocked
		reached[2][75] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 6;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 51: // STATE 76 - model.pml:99 - [rcv?SACK] (0:0:0 - 0)
		reached[2][76] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (4 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 52: // STATE 77 - model.pml:99 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][77] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 53: // STATE 79 - model.pml:100 - [rcv?DATA] (0:0:0 - 0)
		reached[2][79] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 54: // STATE 80 - model.pml:100 - [snd!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][80] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 55: // STATE 82 - model.pml:101 - [(!(outstanding))] (0:0:1 - 0)
		IfNotBlocked
		reached[2][82] = 1;
		if (!( !(((int)((P2 *)_this)->outstanding))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 56: // STATE 83 - model.pml:101 - [snd!SHUTDOWN] (0:0:0 - 0)
		IfNotBlocked
		reached[2][83] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 57: // STATE 87 - model.pml:105 - [st[i] = 7] (0:0:1 - 0)
		IfNotBlocked
		reached[2][87] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 7;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 58: // STATE 88 - model.pml:107 - [rcv?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[2][88] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (2 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 59: // STATE 89 - model.pml:107 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[2][89] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 60: // STATE 91 - model.pml:108 - [rcv?SHUTDOWN] (0:0:0 - 0)
		reached[2][91] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (3 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 61: // STATE 92 - model.pml:108 - [snd!SHUTDOWN_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][92] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 62: // STATE 94 - model.pml:110 - [rcv?DATA] (0:0:0 - 0)
		reached[2][94] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 63: // STATE 95 - model.pml:110 - [snd!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][95] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 64: // STATE 97 - model.pml:111 - [rcv?SACK] (0:0:0 - 0)
		reached[2][97] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (4 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 65: // STATE 101 - model.pml:115 - [st[i] = 8] (0:0:1 - 0)
		IfNotBlocked
		reached[2][101] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 8;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 66: // STATE 102 - model.pml:117 - [rcv?SACK] (0:0:0 - 0)
		reached[2][102] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (4 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 67: // STATE 103 - model.pml:117 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][103] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 68: // STATE 105 - model.pml:118 - [rcv?DATA] (0:0:0 - 0)
		reached[2][105] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 69: // STATE 106 - model.pml:118 - [snd!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][106] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 70: // STATE 108 - model.pml:119 - [(!(outstanding))] (0:0:1 - 0)
		IfNotBlocked
		reached[2][108] = 1;
		if (!( !(((int)((P2 *)_this)->outstanding))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 71: // STATE 109 - model.pml:119 - [snd!SHUTDOWN_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][109] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 72: // STATE 113 - model.pml:123 - [st[i] = 9] (0:0:1 - 0)
		IfNotBlocked
		reached[2][113] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 9;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 73: // STATE 114 - model.pml:125 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[2][114] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 74: // STATE 116 - model.pml:126 - [rcv?SHUTDOWN] (0:0:0 - 0)
		reached[2][116] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (3 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 75: // STATE 117 - model.pml:126 - [snd!SHUTDOWN_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[2][117] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 76: // STATE 119 - model.pml:127 - [rcv?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[2][119] = 1;
		if (q_len(((P2 *)_this)->rcv) == 0) continue;

		XX=1;
		if (2 != qrecv(((P2 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P2 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P2 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P2 *)_this)->rcv);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 77: // STATE 120 - model.pml:127 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[2][120] = 1;
		if (q_full(((P2 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P2 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P2 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 78: // STATE 124 - model.pml:129 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[2][124] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC NetworkBA */
	case 79: // STATE 1 - model.pml:37 - [BtoN?msg] (0:0:1 - 0)
		reached[1][1] = 1;
		if (q_len(now.BtoN) == 0) continue;

		XX=1;
		(trpt+1)->bup.oval = ((P1 *)_this)->msg;
		;
		((P1 *)_this)->msg = qrecv(now.BtoN, XX-1, 0, 1);
#ifdef VAR_RANGES
		logval("NetworkBA:msg", ((P1 *)_this)->msg);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.BtoN);
		sprintf(simtmp, "%d", ((P1 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 80: // STATE 2 - model.pml:37 - [NtoA!msg] (0:0:0 - 0)
		IfNotBlocked
		reached[1][2] = 1;
		if (q_full(now.NtoA))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.NtoA);
		sprintf(simtmp, "%d", ((P1 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.NtoA, 0, ((P1 *)_this)->msg, 1);
		_m = 2; goto P999; /* 0 */
	case 81: // STATE 6 - model.pml:39 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[1][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC NetworkAB */
	case 82: // STATE 1 - model.pml:30 - [AtoN?msg] (0:0:1 - 0)
		reached[0][1] = 1;
		if (q_len(now.AtoN) == 0) continue;

		XX=1;
		(trpt+1)->bup.oval = ((P0 *)_this)->msg;
		;
		((P0 *)_this)->msg = qrecv(now.AtoN, XX-1, 0, 1);
#ifdef VAR_RANGES
		logval("NetworkAB:msg", ((P0 *)_this)->msg);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.AtoN);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 83: // STATE 2 - model.pml:30 - [NtoB!msg] (0:0:0 - 0)
		IfNotBlocked
		reached[0][2] = 1;
		if (q_full(now.NtoB))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.NtoB);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.NtoB, 0, ((P0 *)_this)->msg, 1);
		_m = 2; goto P999; /* 0 */
	case 84: // STATE 6 - model.pml:32 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[0][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */
	case  _T5:	/* np_ */
		if (!((!(trpt->o_pm&4) && !(trpt->tau&128))))
			continue;
		/* else fall through */
	case  _T2:	/* true */
		_m = 3; goto P999;
#undef rand
	}

