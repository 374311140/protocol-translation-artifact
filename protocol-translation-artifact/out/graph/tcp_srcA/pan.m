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
	case 3: // STATE 1 - model.pml:120 - [state[0] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][1] = 1;
		(trpt+1)->bup.oval = now.state[0];
		now.state[0] = 0;
#ifdef VAR_RANGES
		logval("state[0]", now.state[0]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 2 - model.pml:121 - [state[1] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][2] = 1;
		(trpt+1)->bup.oval = now.state[1];
		now.state[1] = 0;
#ifdef VAR_RANGES
		logval("state[1]", now.state[1]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 3 - model.pml:122 - [(run TCP(AtoN,NtoA,0))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 1, now.AtoN, now.NtoA, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 4 - model.pml:123 - [(run TCP(BtoN,NtoB,1))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][4] = 1;
		if (!(addproc(II, 1, 1, now.BtoN, now.NtoB, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 5 - model.pml:124 - [(run Network())] (0:0:0 - 0)
		IfNotBlocked
		reached[2][5] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 7 - model.pml:127 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[2][7] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC TCP */
	case 9: // STATE 1 - model.pml:47 - [state[i] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][1] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 0;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 3 - model.pml:52 - [snd!SYN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][3] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 7, 1);
		_m = 2; goto P999; /* 0 */
	case 11: // STATE 7 - model.pml:57 - [state[i] = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[1][7] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 1;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 8 - model.pml:59 - [rcv?SYN] (0:0:0 - 0)
		reached[1][8] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (7 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 13: // STATE 9 - model.pml:59 - [snd!SYN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][9] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 7, 1);
		_m = 2; goto P999; /* 0 */
	case 14: // STATE 10 - model.pml:60 - [snd!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][10] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 15: // STATE 12 - model.pml:62 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][12] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 16: // STATE 16 - model.pml:66 - [state[i] = 2] (0:0:1 - 0)
		IfNotBlocked
		reached[1][16] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 2;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 17: // STATE 17 - model.pml:68 - [rcv?SYN] (0:0:0 - 0)
		reached[1][17] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (7 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 18: // STATE 18 - model.pml:71 - [rcv?ACK] (0:0:0 - 0)
		reached[1][18] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 19: // STATE 19 - model.pml:71 - [snd!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][19] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 20: // STATE 21 - model.pml:73 - [snd!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][21] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 21: // STATE 25 - model.pml:75 - [rcv?ACK] (0:0:0 - 0)
		reached[1][25] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 22: // STATE 26 - model.pml:75 - [rcv?SYN] (0:0:0 - 0)
		reached[1][26] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (7 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 23: // STATE 27 - model.pml:75 - [snd!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][27] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 24: // STATE 29 - model.pml:77 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][29] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 25: // STATE 33 - model.pml:80 - [state[i] = 3] (0:0:1 - 0)
		IfNotBlocked
		reached[1][33] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 3;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 26: // STATE 34 - model.pml:81 - [rcv?ACK] (0:0:0 - 0)
		reached[1][34] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 27: // STATE 36 - model.pml:84 - [state[i] = 4] (0:0:1 - 0)
		IfNotBlocked
		reached[1][36] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 4;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 28: // STATE 37 - model.pml:87 - [snd!FIN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][37] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 6, 1);
		_m = 2; goto P999; /* 0 */
	case 29: // STATE 39 - model.pml:89 - [rcv?FIN] (0:0:0 - 0)
		reached[1][39] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (6 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 30: // STATE 40 - model.pml:89 - [snd!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][40] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 31: // STATE 44 - model.pml:92 - [state[i] = 5] (0:0:1 - 0)
		IfNotBlocked
		reached[1][44] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 5;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 32: // STATE 45 - model.pml:95 - [rcv?FIN] (0:0:0 - 0)
		reached[1][45] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (6 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 33: // STATE 46 - model.pml:95 - [snd!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][46] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 34: // STATE 48 - model.pml:97 - [rcv?ACK] (0:0:0 - 0)
		reached[1][48] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 35: // STATE 52 - model.pml:100 - [state[i] = 6] (0:0:1 - 0)
		IfNotBlocked
		reached[1][52] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 6;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 36: // STATE 53 - model.pml:101 - [snd!FIN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][53] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 6, 1);
		_m = 2; goto P999; /* 0 */
	case 37: // STATE 55 - model.pml:103 - [state[i] = 7] (0:0:1 - 0)
		IfNotBlocked
		reached[1][55] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 7;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 38: // STATE 56 - model.pml:104 - [rcv?FIN] (0:0:0 - 0)
		reached[1][56] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (6 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 39: // STATE 57 - model.pml:104 - [snd!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][57] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 40: // STATE 59 - model.pml:106 - [state[i] = 8] (0:0:1 - 0)
		IfNotBlocked
		reached[1][59] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 8;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 41: // STATE 60 - model.pml:107 - [rcv?ACK] (0:0:0 - 0)
		reached[1][60] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 42: // STATE 62 - model.pml:109 - [state[i] = 9] (0:0:1 - 0)
		IfNotBlocked
		reached[1][62] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 9;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 43: // STATE 63 - model.pml:110 - [rcv?ACK] (0:0:0 - 0)
		reached[1][63] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->rcv-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->rcv, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->rcv);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 44: // STATE 65 - model.pml:112 - [state[i] = 10] (0:0:1 - 0)
		IfNotBlocked
		reached[1][65] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 10;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 45: // STATE 67 - model.pml:115 - [state[i] = -(1)] (0:0:1 - 0)
		IfNotBlocked
		reached[1][67] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] =  -(1);
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 46: // STATE 68 - model.pml:116 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[1][68] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Network */
	case 47: // STATE 1 - model.pml:33 - [AtoN?msg] (0:0:1 - 0)
		reached[0][1] = 1;
		if (q_len(now.AtoN) == 0) continue;

		XX=1;
		(trpt+1)->bup.oval = ((P0 *)_this)->msg;
		;
		((P0 *)_this)->msg = qrecv(now.AtoN, XX-1, 0, 1);
#ifdef VAR_RANGES
		logval("Network:msg", ((P0 *)_this)->msg);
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
	case 48: // STATE 2 - model.pml:35 - [NtoB!msg] (0:0:0 - 0)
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
	case 49: // STATE 5 - model.pml:37 - [BtoN?msg] (0:0:1 - 0)
		reached[0][5] = 1;
		if (q_len(now.BtoN) == 0) continue;

		XX=1;
		(trpt+1)->bup.oval = ((P0 *)_this)->msg;
		;
		((P0 *)_this)->msg = qrecv(now.BtoN, XX-1, 0, 1);
#ifdef VAR_RANGES
		logval("Network:msg", ((P0 *)_this)->msg);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", now.BtoN);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 50: // STATE 6 - model.pml:39 - [NtoA!msg] (0:0:0 - 0)
		IfNotBlocked
		reached[0][6] = 1;
		if (q_full(now.NtoA))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", now.NtoA);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		
		qsend(now.NtoA, 0, ((P0 *)_this)->msg, 1);
		_m = 2; goto P999; /* 0 */
	case 51: // STATE 12 - model.pml:42 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[0][12] = 1;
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

