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
	case 3: // STATE 1 - model.pml:132 - [state[0] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][1] = 1;
		(trpt+1)->bup.oval = now.state[0];
		now.state[0] = 0;
#ifdef VAR_RANGES
		logval("state[0]", now.state[0]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 2 - model.pml:133 - [state[1] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[2][2] = 1;
		(trpt+1)->bup.oval = now.state[1];
		now.state[1] = 0;
#ifdef VAR_RANGES
		logval("state[1]", now.state[1]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 3 - model.pml:134 - [(run IRP_0(AtoN,NtoB,BtoN,NtoA))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 0, now.AtoN, now.NtoB, now.BtoN, now.NtoA)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 4 - model.pml:135 - [(run IRP_1(AtoN,NtoA,0))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][4] = 1;
		if (!(addproc(II, 1, 1, now.AtoN, now.NtoA, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 5 - model.pml:136 - [(run IRP_1(BtoN,NtoB,1))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][5] = 1;
		if (!(addproc(II, 1, 1, now.BtoN, now.NtoB, 1, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 7 - model.pml:138 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[2][7] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC IRP_1 */
	case 9: // STATE 3 - model.pml:45 - [state[i] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][3] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 0;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 5 - model.pml:47 - [state[i] = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[1][5] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 1;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 11: // STATE 7 - model.pml:49 - [state[i] = 2] (0:0:1 - 0)
		IfNotBlocked
		reached[1][7] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 2;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 9 - model.pml:51 - [state[i] = 3] (0:0:1 - 0)
		IfNotBlocked
		reached[1][9] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 3;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 13: // STATE 11 - model.pml:53 - [state[i] = 4] (0:0:1 - 0)
		IfNotBlocked
		reached[1][11] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 4;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 13 - model.pml:55 - [state[i] = 5] (0:0:1 - 0)
		IfNotBlocked
		reached[1][13] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 5;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 15: // STATE 15 - model.pml:57 - [state[i] = 6] (0:0:1 - 0)
		IfNotBlocked
		reached[1][15] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 6;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 16: // STATE 17 - model.pml:59 - [state[i] = 7] (0:0:1 - 0)
		IfNotBlocked
		reached[1][17] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 7;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 17: // STATE 19 - model.pml:61 - [state[i] = 8] (0:0:1 - 0)
		IfNotBlocked
		reached[1][19] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 8;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 18: // STATE 21 - model.pml:63 - [state[i] = 9] (0:0:1 - 0)
		IfNotBlocked
		reached[1][21] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 9;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 19: // STATE 23 - model.pml:65 - [state[i] = 10] (0:0:1 - 0)
		IfNotBlocked
		reached[1][23] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 10;
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 20: // STATE 25 - model.pml:67 - [state[i] = -(1)] (0:0:1 - 0)
		IfNotBlocked
		reached[1][25] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] =  -(1);
#ifdef VAR_RANGES
		logval("state[IRP_1:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 21: // STATE 27 - model.pml:70 - [ir_chan_1?ACK] (0:0:0 - 0)
		reached[1][27] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 22: // STATE 29 - model.pml:71 - [ir_chan_0!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][29] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 23: // STATE 36 - model.pml:78 - [ir_chan_0!SYN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][36] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 7, 1);
		_m = 2; goto P999; /* 0 */
	case 24: // STATE 40 - model.pml:82 - [ir_chan_1?SYN] (0:0:0 - 0)
		reached[1][40] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (7 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 25: // STATE 42 - model.pml:83 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][42] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 26: // STATE 46 - model.pml:87 - [ir_chan_1?SYN] (0:0:0 - 0)
		reached[1][46] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (7 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 27: // STATE 48 - model.pml:88 - [ir_chan_1?ACK] (0:0:0 - 0)
		reached[1][48] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 28: // STATE 50 - model.pml:89 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][50] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 29: // STATE 54 - model.pml:93 - [ir_chan_0!FIN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][54] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 6, 1);
		_m = 2; goto P999; /* 0 */
	case 30: // STATE 56 - model.pml:94 - [ir_chan_1?FIN] (0:0:0 - 0)
		reached[1][56] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (6 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 31: // STATE 60 - model.pml:98 - [ir_chan_1?FIN] (0:0:0 - 0)
		reached[1][60] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (6 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 32: // STATE 62 - model.pml:99 - [ir_chan_1?ACK] (0:0:0 - 0)
		reached[1][62] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 33: // STATE 66 - model.pml:102 - [ir_chan_0!SYN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][66] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 7, 1);
		_m = 2; goto P999; /* 0 */
	case 34: // STATE 68 - model.pml:104 - [ir_chan_0!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][68] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 35: // STATE 70 - model.pml:106 - [ir_chan_0!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][70] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 36: // STATE 72 - model.pml:108 - [ir_chan_1?SYN] (0:0:0 - 0)
		reached[1][72] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (7 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 37: // STATE 74 - model.pml:110 - [ir_chan_0!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][74] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 38: // STATE 76 - model.pml:112 - [ir_chan_1?ACK] (0:0:0 - 0)
		reached[1][76] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 39: // STATE 78 - model.pml:114 - [ir_chan_0!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][78] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 40: // STATE 80 - model.pml:116 - [ir_chan_0!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][80] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 41: // STATE 82 - model.pml:118 - [ir_chan_0!FIN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][82] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 6, 1);
		_m = 2; goto P999; /* 0 */
	case 42: // STATE 84 - model.pml:120 - [ir_chan_1?FIN] (0:0:0 - 0)
		reached[1][84] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (6 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 43: // STATE 86 - model.pml:122 - [ir_chan_0!ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][86] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 44: // STATE 88 - model.pml:124 - [ir_chan_1?ACK] (0:0:0 - 0)
		reached[1][88] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 45: // STATE 90 - model.pml:126 - [ir_chan_1?ACK] (0:0:0 - 0)
		reached[1][90] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_1-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 46: // STATE 93 - model.pml:128 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[1][93] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC IRP_0 */
	case 47: // STATE 1 - model.pml:30 - [ir_chan_0?msg] (0:0:1 - 0)
		reached[0][1] = 1;
		if (q_len(((P0 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		(trpt+1)->bup.oval = ((P0 *)_this)->msg;
		;
		((P0 *)_this)->msg = qrecv(((P0 *)_this)->ir_chan_0, XX-1, 0, 1);
#ifdef VAR_RANGES
		logval("IRP_0:msg", ((P0 *)_this)->msg);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P0 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 48: // STATE 3 - model.pml:31 - [ir_chan_2?msg] (0:0:1 - 0)
		reached[0][3] = 1;
		if (q_len(((P0 *)_this)->ir_chan_2) == 0) continue;

		XX=1;
		(trpt+1)->bup.oval = ((P0 *)_this)->msg;
		;
		((P0 *)_this)->msg = qrecv(((P0 *)_this)->ir_chan_2, XX-1, 0, 1);
#ifdef VAR_RANGES
		logval("IRP_0:msg", ((P0 *)_this)->msg);
#endif
		;
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P0 *)_this)->ir_chan_2);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 49: // STATE 7 - model.pml:34 - [ir_chan_1!msg] (0:0:0 - 0)
		IfNotBlocked
		reached[0][7] = 1;
		if (q_full(((P0 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P0 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P0 *)_this)->ir_chan_1, 0, ((P0 *)_this)->msg, 1);
		_m = 2; goto P999; /* 0 */
	case 50: // STATE 9 - model.pml:36 - [ir_chan_3!msg] (0:0:0 - 0)
		IfNotBlocked
		reached[0][9] = 1;
		if (q_full(((P0 *)_this)->ir_chan_3))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P0 *)_this)->ir_chan_3);
		sprintf(simtmp, "%d", ((P0 *)_this)->msg); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P0 *)_this)->ir_chan_3, 0, ((P0 *)_this)->msg, 1);
		_m = 2; goto P999; /* 0 */
	case 51: // STATE 12 - model.pml:38 - [-end-] (0:0:0 - 0)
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

