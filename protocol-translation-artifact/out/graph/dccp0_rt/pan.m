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
	case 3: // STATE 1 - model.pml:130 - [(run IRP_0(AtoN,NtoB,BtoN,NtoA))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][1] = 1;
		if (!(addproc(II, 1, 0, now.AtoN, now.NtoB, now.BtoN, now.NtoA)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 2 - model.pml:131 - [(run IRP_1(AtoN,NtoA,0))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][2] = 1;
		if (!(addproc(II, 1, 1, now.AtoN, now.NtoA, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 3 - model.pml:132 - [(run IRP_1(BtoN,NtoB,1))] (0:0:0 - 0)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 1, now.BtoN, now.NtoB, 1, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 5 - model.pml:134 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[2][5] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC IRP_1 */
	case 7: // STATE 3 - model.pml:29 - [I_am_active = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][3] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 0;
#ifdef VAR_RANGES
		logval("IRP_1:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 5 - model.pml:32 - [ir_chan_1?DCCP_REQUEST] (0:0:0 - 0)
		reached[1][5] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (10 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 10); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 9: // STATE 7 - model.pml:33 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][7] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 10: // STATE 11 - model.pml:36 - [I_am_active = 1] (0:0:1 - 0)
		IfNotBlocked
		reached[1][11] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 1;
#ifdef VAR_RANGES
		logval("IRP_1:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 11: // STATE 13 - model.pml:38 - [I_am_active = 0] (0:0:1 - 0)
		IfNotBlocked
		reached[1][13] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 0;
#ifdef VAR_RANGES
		logval("IRP_1:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 15 - model.pml:41 - [ir_chan_1?DCCP_DATA] (0:0:0 - 0)
		reached[1][15] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (8 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 13: // STATE 17 - model.pml:42 - [ir_chan_1?DCCP_DATAACK] (0:0:0 - 0)
		reached[1][17] = 1;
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
	case 14: // STATE 19 - model.pml:43 - [ir_chan_0!DCCP_DATAACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][19] = 1;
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
	case 15: // STATE 20 - model.pml:44 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][20] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 16: // STATE 22 - model.pml:45 - [ir_chan_1?DCCP_CLOSEREQ] (0:0:0 - 0)
		reached[1][22] = 1;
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
	case 17: // STATE 24 - model.pml:46 - [ir_chan_1?DCCP_CLOSE] (0:0:0 - 0)
		reached[1][24] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 18: // STATE 26 - model.pml:47 - [ir_chan_1?DCCP_ACK] (0:0:0 - 0)
		reached[1][26] = 1;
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
	case 19: // STATE 31 - model.pml:51 - [ir_chan_0!DCCP_DATA] (0:0:0 - 0)
		IfNotBlocked
		reached[1][31] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 20: // STATE 32 - model.pml:52 - [ir_chan_0!DCCP_DATAACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][32] = 1;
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
	case 21: // STATE 33 - model.pml:53 - [ir_chan_1?DCCP_ACK] (0:0:0 - 0)
		reached[1][33] = 1;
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
	case 22: // STATE 34 - model.pml:54 - [ir_chan_1?DCCP_DATA] (0:0:0 - 0)
		reached[1][34] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (8 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 23: // STATE 35 - model.pml:55 - [ir_chan_1?DCCP_DATAACK] (0:0:0 - 0)
		reached[1][35] = 1;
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
	case 24: // STATE 36 - model.pml:56 - [((I_am_active==1))] (0:0:1 - 0)
		IfNotBlocked
		reached[1][36] = 1;
		if (!((((int)((P1 *)_this)->I_am_active)==1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 25: // STATE 38 - model.pml:57 - [ir_chan_1?DCCP_CLOSE] (0:0:0 - 0)
		reached[1][38] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 26: // STATE 40 - model.pml:58 - [((I_am_active==1))] (0:0:1 - 0)
		IfNotBlocked
		reached[1][40] = 1;
		if (!((((int)((P1 *)_this)->I_am_active)==1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 27: // STATE 42 - model.pml:59 - [ir_chan_1?DCCP_CLOSEREQ] (0:0:0 - 0)
		reached[1][42] = 1;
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
	case 28: // STATE 49 - model.pml:64 - [ir_chan_1?DCCP_CLOSE] (0:0:0 - 0)
		reached[1][49] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 29: // STATE 51 - model.pml:65 - [ir_chan_1?DCCP_RESET] (0:0:0 - 0)
		reached[1][51] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 30: // STATE 53 - model.pml:66 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][53] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 31: // STATE 57 - model.pml:70 - [ir_chan_1?DCCP_RESET] (0:0:0 - 0)
		reached[1][57] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 32: // STATE 59 - model.pml:71 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][59] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 33: // STATE 65 - model.pml:77 - [ir_chan_0!DCCP_RESET] (0:0:0 - 0)
		IfNotBlocked
		reached[1][65] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 34: // STATE 75 - model.pml:85 - [ir_chan_0!DCCP_REQUEST] (0:0:0 - 0)
		IfNotBlocked
		reached[1][75] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 10); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 10, 1);
		_m = 2; goto P999; /* 0 */
	case 35: // STATE 79 - model.pml:89 - [ir_chan_1?DCCP_RESPONSE] (0:0:0 - 0)
		reached[1][79] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (9 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 36: // STATE 81 - model.pml:90 - [ir_chan_1?DCCP_RESET] (0:0:0 - 0)
		reached[1][81] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 37: // STATE 83 - model.pml:91 - [ir_chan_1?DCCP_SYNC] (0:0:0 - 0)
		reached[1][83] = 1;
		if (q_len(((P1 *)_this)->ir_chan_1) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->ir_chan_1, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 38: // STATE 85 - model.pml:92 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][85] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 39: // STATE 89 - model.pml:96 - [ir_chan_1?DCCP_ACK] (0:0:0 - 0)
		reached[1][89] = 1;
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
	case 40: // STATE 91 - model.pml:97 - [ir_chan_1?DCCP_DATAACK] (0:0:0 - 0)
		reached[1][91] = 1;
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
	case 41: // STATE 93 - model.pml:98 - [(timeout)] (0:0:0 - 0)
		IfNotBlocked
		reached[1][93] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 42: // STATE 95 - model.pml:99 - [ir_chan_0!DCCP_DATA] (0:0:0 - 0)
		IfNotBlocked
		reached[1][95] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 43: // STATE 99 - model.pml:102 - [ir_chan_0!DCCP_RESPONSE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][99] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 9, 1);
		_m = 2; goto P999; /* 0 */
	case 44: // STATE 101 - model.pml:104 - [ir_chan_0!DCCP_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][101] = 1;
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
	case 45: // STATE 103 - model.pml:106 - [ir_chan_0!DCCP_RESET] (0:0:0 - 0)
		IfNotBlocked
		reached[1][103] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 46: // STATE 105 - model.pml:108 - [ir_chan_0!DCCP_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][105] = 1;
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
	case 47: // STATE 107 - model.pml:110 - [ir_chan_0!DCCP_ACK] (0:0:0 - 0)
		IfNotBlocked
		reached[1][107] = 1;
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
	case 48: // STATE 109 - model.pml:112 - [ir_chan_0!DCCP_CLOSE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][109] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 49: // STATE 111 - model.pml:114 - [ir_chan_0!DCCP_RESET] (0:0:0 - 0)
		IfNotBlocked
		reached[1][111] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 50: // STATE 113 - model.pml:116 - [ir_chan_0!DCCP_CLOSEREQ] (0:0:0 - 0)
		IfNotBlocked
		reached[1][113] = 1;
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
	case 51: // STATE 115 - model.pml:118 - [ir_chan_0!DCCP_RESET] (0:0:0 - 0)
		IfNotBlocked
		reached[1][115] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 52: // STATE 117 - model.pml:120 - [ir_chan_0!DCCP_CLOSE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][117] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 53: // STATE 119 - model.pml:122 - [ir_chan_0!DCCP_CLOSE] (0:0:0 - 0)
		IfNotBlocked
		reached[1][119] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 54: // STATE 121 - model.pml:124 - [ir_chan_0!DCCP_RESET] (0:0:0 - 0)
		IfNotBlocked
		reached[1][121] = 1;
		if (q_full(((P1 *)_this)->ir_chan_0))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->ir_chan_0);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->ir_chan_0, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 55: // STATE 124 - model.pml:126 - [-end-] (0:0:0 - 0)
		IfNotBlocked
		reached[1][124] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC IRP_0 */
	case 56: // STATE 1 - model.pml:13 - [ir_chan_0?msg] (0:0:1 - 0)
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
	case 57: // STATE 3 - model.pml:14 - [ir_chan_2?msg] (0:0:1 - 0)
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
	case 58: // STATE 7 - model.pml:17 - [ir_chan_1!msg] (0:0:0 - 0)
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
	case 59: // STATE 9 - model.pml:19 - [ir_chan_3!msg] (0:0:0 - 0)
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
	case 60: // STATE 12 - model.pml:21 - [-end-] (0:0:0 - 0)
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

