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
	case 3: // STATE 1 - model.pml:164 - [(run IRP_0(AtoN,NtoB))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][1] = 1;
		if (!(addproc(II, 1, 0, now.AtoN, now.NtoB, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 2 - model.pml:165 - [(run IRP_0(BtoN,NtoA))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][2] = 1;
		if (!(addproc(II, 1, 0, now.BtoN, now.NtoA, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 3 - model.pml:166 - [(run IRP_1(NtoA,AtoN,0,1))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 1, now.NtoA, now.AtoN, 0, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 4 - model.pml:167 - [(run IRP_1(NtoB,BtoN,1,0))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][4] = 1;
		if (!(addproc(II, 1, 1, now.NtoB, now.BtoN, 1, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 6 - model.pml:169 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[2][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC IRP_1 */
	case 8: // STATE 3 - model.pml:26 - [st[i] = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][3] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 0;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 9: // STATE 5 - model.pml:28 - [st[i] = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[1][5] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 1;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 7 - model.pml:30 - [st[i] = 2] (0:0:1 - 0)
		IfNotBlocked
		reached[1][7] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 2;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 11: // STATE 9 - model.pml:32 - [st[i] = 4] (0:0:1 - 0)
		IfNotBlocked
		reached[1][9] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 4;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 11 - model.pml:34 - [st[i] = 5] (0:0:1 - 0)
		IfNotBlocked
		reached[1][11] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 5;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 13: // STATE 13 - model.pml:36 - [st[i] = 6] (0:0:1 - 0)
		IfNotBlocked
		reached[1][13] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 6;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 15 - model.pml:38 - [st[i] = 7] (0:0:1 - 0)
		IfNotBlocked
		reached[1][15] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 7;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 15: // STATE 17 - model.pml:40 - [st[i] = 8] (0:0:1 - 0)
		IfNotBlocked
		reached[1][17] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 8;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 16: // STATE 19 - model.pml:42 - [st[i] = 9] (0:0:1 - 0)
		IfNotBlocked
		reached[1][19] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P1 *)_this)->i, 2) ];
		now.st[ Index(((P1 *)_this)->i, 2) ] = 9;
#ifdef VAR_RANGES
		logval("st[IRP_1:i]", now.st[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 17: // STATE 21 - model.pml:45 - [ir_chan_0?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[1][21] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 18: // STATE 23 - model.pml:46 - [ir_chan_0?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[1][23] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 19: // STATE 27 - model.pml:48 - [(!(is_active))] (0:0:0 - 0)
		IfNotBlocked
		reached[1][27] = 1;
		if (!( !(((int)((P1 *)_this)->is_active))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 20: // STATE 29 - model.pml:49 - [(is_active)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][29] = 1;
		if (!(((int)((P1 *)_this)->is_active)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 21: // STATE 33 - model.pml:53 - [ir_chan_0?INIT] (0:0:0 - 0)
		reached[1][33] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (9 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 22: // STATE 35 - model.pml:54 - [ir_chan_0?COOKIE_ECHO] (0:0:0 - 0)
		reached[1][35] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (7 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 23: // STATE 37 - model.pml:55 - [ir_chan_0?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[1][37] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 24: // STATE 39 - model.pml:56 - [ir_chan_0?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[1][39] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 25: // STATE 43 - model.pml:60 - [ir_chan_0?INIT_ACK] (0:0:0 - 0)
		reached[1][43] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (8 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 26: // STATE 45 - model.pml:61 - [ir_chan_0?INIT] (0:0:0 - 0)
		reached[1][45] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (9 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 27: // STATE 47 - model.pml:62 - [ir_chan_0?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[1][47] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 28: // STATE 49 - model.pml:63 - [ir_chan_0?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[1][49] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 29: // STATE 53 - model.pml:67 - [ir_chan_0?COOKIE_ACK] (0:0:0 - 0)
		reached[1][53] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (6 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 30: // STATE 55 - model.pml:68 - [ir_chan_0?INIT] (0:0:0 - 0)
		reached[1][55] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (9 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 31: // STATE 57 - model.pml:69 - [ir_chan_0?INIT_ACK] (0:0:0 - 0)
		reached[1][57] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (8 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 32: // STATE 59 - model.pml:70 - [ir_chan_0?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[1][59] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 33: // STATE 61 - model.pml:71 - [ir_chan_0?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[1][61] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 34: // STATE 65 - model.pml:75 - [(!(data_sent))] (0:0:1 - 0)
		IfNotBlocked
		reached[1][65] = 1;
		if (!( !(((int)((P1 *)_this)->data_sent))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 35: // STATE 67 - model.pml:76 - [ir_chan_0?DATA] (0:0:0 - 0)
		reached[1][67] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 36: // STATE 69 - model.pml:77 - [ir_chan_0?SACK] (0:0:0 - 0)
		reached[1][69] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 37: // STATE 73 - model.pml:79 - [(!(outstanding))] (0:0:0 - 0)
		IfNotBlocked
		reached[1][73] = 1;
		if (!( !(((int)((P1 *)_this)->outstanding))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 38: // STATE 75 - model.pml:80 - [ir_chan_0?SHUTDOWN] (0:0:0 - 0)
		reached[1][75] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 39: // STATE 80 - model.pml:84 - [ir_chan_0?SACK] (0:0:0 - 0)
		reached[1][80] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 40: // STATE 82 - model.pml:85 - [ir_chan_0?DATA] (0:0:0 - 0)
		reached[1][82] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 41: // STATE 84 - model.pml:86 - [(!(outstanding))] (0:0:1 - 0)
		IfNotBlocked
		reached[1][84] = 1;
		if (!( !(((int)((P1 *)_this)->outstanding))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 42: // STATE 88 - model.pml:90 - [ir_chan_0?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[1][88] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 43: // STATE 90 - model.pml:91 - [ir_chan_0?SHUTDOWN] (0:0:0 - 0)
		reached[1][90] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 44: // STATE 92 - model.pml:92 - [ir_chan_0?DATA] (0:0:0 - 0)
		reached[1][92] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 45: // STATE 94 - model.pml:93 - [ir_chan_0?SACK] (0:0:0 - 0)
		reached[1][94] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 46: // STATE 98 - model.pml:97 - [ir_chan_0?SACK] (0:0:0 - 0)
		reached[1][98] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 47: // STATE 100 - model.pml:98 - [ir_chan_0?DATA] (0:0:0 - 0)
		reached[1][100] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (5 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 48: // STATE 102 - model.pml:99 - [(!(outstanding))] (0:0:1 - 0)
		IfNotBlocked
		reached[1][102] = 1;
		if (!( !(((int)((P1 *)_this)->outstanding))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 49: // STATE 106 - model.pml:103 - [ir_chan_0?SHUTDOWN_COMPLETE] (0:0:0 - 0)
		reached[1][106] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 50: // STATE 108 - model.pml:104 - [ir_chan_0?SHUTDOWN] (0:0:0 - 0)
		reached[1][108] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 51: // STATE 110 - model.pml:105 - [ir_chan_0?SHUTDOWN_ACK] (0:0:0 - 0)
		reached[1][110] = 1;
		if (q_len(((P1 *)_this)->ir_chan_0) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->ir_chan_0, 0, 0, 0)) continue;
		
#ifndef BFS_PAR
		if (q_flds[((Q0 *)qptr(((P1 *)_this)->ir_chan_0-1))->_t] != 1)
			Uerror("wrong nr of msg fields in rcv");
#endif
		;
		qrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1);
		
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[32];
			sprintf(simvals, "%d?", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 52: // STATE 114 - model.pml:108 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][114] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->outstanding);
		((P1 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("IRP_1:outstanding", ((int)((P1 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 53: // STATE 116 - model.pml:110 - [data_sent = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][116] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->data_sent);
		((P1 *)_this)->data_sent = 0;
#ifdef VAR_RANGES
		logval("IRP_1:data_sent", ((int)((P1 *)_this)->data_sent));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 54: // STATE 118 - model.pml:112 - [ir_chan_1!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][118] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 55: // STATE 120 - model.pml:114 - [ir_chan_1!INIT] (0:0:0 - 0)
		IfNotBlocked
		reached[1][120] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 9, 1);
		_m = 2; goto P999; /* 0 */
	case 56: // STATE 122 - model.pml:116 - [ir_chan_1!INIT_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][122] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 57: // STATE 124 - model.pml:118 - [ir_chan_1!COOKIE_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][124] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 6); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 6, 1);
		_m = 2; goto P999; /* 0 */
	case 58: // STATE 126 - model.pml:120 - [ir_chan_1!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][126] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 59: // STATE 128 - model.pml:122 - [ir_chan_1!COOKIE_ECHO] (0:0:0 - 0)
		IfNotBlocked
		reached[1][128] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 7); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 7, 1);
		_m = 2; goto P999; /* 0 */
	case 60: // STATE 130 - model.pml:124 - [ir_chan_1!INIT_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][130] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 61: // STATE 132 - model.pml:126 - [ir_chan_1!INIT_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][132] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 62: // STATE 134 - model.pml:128 - [ir_chan_1!DATA] (0:0:0 - 0)
		IfNotBlocked
		reached[1][134] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 5); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 5, 1);
		_m = 2; goto P999; /* 0 */
	case 63: // STATE 136 - model.pml:130 - [outstanding = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[1][136] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->outstanding);
		((P1 *)_this)->outstanding = 1;
#ifdef VAR_RANGES
		logval("IRP_1:outstanding", ((int)((P1 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 64: // STATE 138 - model.pml:132 - [data_sent = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[1][138] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->data_sent);
		((P1 *)_this)->data_sent = 1;
#ifdef VAR_RANGES
		logval("IRP_1:data_sent", ((int)((P1 *)_this)->data_sent));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 65: // STATE 140 - model.pml:134 - [ir_chan_1!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][140] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 66: // STATE 142 - model.pml:136 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][142] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->outstanding);
		((P1 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("IRP_1:outstanding", ((int)((P1 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 67: // STATE 144 - model.pml:138 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][144] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->outstanding);
		((P1 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("IRP_1:outstanding", ((int)((P1 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 68: // STATE 146 - model.pml:140 - [ir_chan_1!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][146] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 69: // STATE 148 - model.pml:142 - [ir_chan_1!SHUTDOWN] (0:0:0 - 0)
		IfNotBlocked
		reached[1][148] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 70: // STATE 150 - model.pml:144 - [ir_chan_1!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][150] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 71: // STATE 152 - model.pml:146 - [ir_chan_1!SHUTDOWN_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][152] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 72: // STATE 154 - model.pml:148 - [ir_chan_1!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][154] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 73: // STATE 156 - model.pml:150 - [outstanding = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][156] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->outstanding);
		((P1 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("IRP_1:outstanding", ((int)((P1 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 74: // STATE 158 - model.pml:152 - [ir_chan_1!SACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][158] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 75: // STATE 160 - model.pml:154 - [ir_chan_1!SHUTDOWN_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][160] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 76: // STATE 162 - model.pml:156 - [ir_chan_1!SHUTDOWN_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][162] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 77: // STATE 164 - model.pml:158 - [ir_chan_1!SHUTDOWN_COMPLETE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][164] = 1;
		if (q_full(((P1 *)_this)->ir_chan_1))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_1);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_1, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 78: // STATE 167 - model.pml:160 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[1][167] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC IRP_0 */
	case 79: // STATE 1 - model.pml:13 - [ir_chan_0?msg] (0:0:1 - 0)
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
	case 80: // STATE 3 - model.pml:15 - [ir_chan_1!msg] (0:0:0 - 0)
		IfNotBlocked
		reached[0][3] = 1;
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
	case 81: // STATE 6 - model.pml:17 - [-end-] (0:0:0 - 0)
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

