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

		 /* CLAIM theta2 */
	case 3: // STATE 1 - _spin_nvr.tmp:3 - [(!(!(((DCCP[2]._p==TIMEWAIT)&&(DCCP[3]._p==TIMEWAIT)))))] (6:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported1 = 0;
			if (verbose && !reported1)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported1 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][1] = 1;
		if (!( !( !(((((int)((P1 *)Pptr(BASE+2))->_p)==98)&&(((int)((P1 *)Pptr(BASE+3))->_p)==98))))))
			continue;
		/* merge: assert(!(!(!(((DCCP[2]._p==TIMEWAIT)&&(DCCP[3]._p==TIMEWAIT))))))(0, 2, 6) */
		reached[3][2] = 1;
		spin_assert( !( !( !(((((int)((P1 *)Pptr(BASE+2))->_p)==98)&&(((int)((P1 *)Pptr(BASE+3))->_p)==98))))), " !( !( !(((DCCP[2]._p==TIMEWAIT)&&(DCCP[3]._p==TIMEWAIT)))))", II, tt, t);
		/* merge: .(goto)(0, 7, 6) */
		reached[3][7] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 4: // STATE 10 - _spin_nvr.tmp:8 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported10 = 0;
			if (verbose && !reported10)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported10 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][10] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC :init: */
	case 5: // STATE 1 - m.pml:130 - [(run Network())] (0:0:0 - 1)
		IfNotBlocked
		reached[2][1] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 2 - m.pml:131 - [(run DCCP(AtoN,NtoA,0))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][2] = 1;
		if (!(addproc(II, 1, 1, now.AtoN, now.NtoA, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 3 - m.pml:132 - [(run DCCP(BtoN,NtoB,1))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 1, now.BtoN, now.NtoB, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 5 - m.pml:135 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[2][5] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC DCCP */
	case 9: // STATE 1 - m.pml:38 - [I_am_active = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[1][1] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 0;
#ifdef VAR_RANGES
		logval("DCCP:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 3 - m.pml:41 - [snd!DCCP_REQUEST] (0:0:0 - 1)
		IfNotBlocked
		reached[1][3] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 10); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 10, 1);
		_m = 2; goto P999; /* 0 */
	case 11: // STATE 7 - m.pml:46 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
		reached[1][7] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (10 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 10); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 12: // STATE 8 - m.pml:47 - [snd!DCCP_RESPONSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][8] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 9, 1);
		_m = 2; goto P999; /* 0 */
	case 13: // STATE 10 - m.pml:49 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][10] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 14: // STATE 14 - m.pml:52 - [I_am_active = 1] (0:0:1 - 3)
		IfNotBlocked
		reached[1][14] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 1;
#ifdef VAR_RANGES
		logval("DCCP:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 15: // STATE 15 - m.pml:54 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][15] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (9 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 9); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 16: // STATE 16 - m.pml:55 - [snd!DCCP_ACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][16] = 1;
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
	case 17: // STATE 18 - m.pml:57 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][18] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 18: // STATE 20 - m.pml:58 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][20] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (2 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 19: // STATE 21 - m.pml:58 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][21] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 20: // STATE 23 - m.pml:59 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][23] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 21: // STATE 27 - m.pml:62 - [I_am_active = 0] (0:0:1 - 3)
		IfNotBlocked
		reached[1][27] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 0;
#ifdef VAR_RANGES
		logval("DCCP:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 22: // STATE 28 - m.pml:64 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][28] = 1;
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
	case 23: // STATE 30 - m.pml:65 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][30] = 1;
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
	case 24: // STATE 32 - m.pml:66 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][32] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 25: // STATE 33 - m.pml:68 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][33] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 26: // STATE 38 - m.pml:72 - [snd!DCCP_DATA] (0:0:0 - 1)
		IfNotBlocked
		reached[1][38] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 27: // STATE 42 - m.pml:76 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][42] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (8 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 28: // STATE 43 - m.pml:76 - [snd!DCCP_ACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][43] = 1;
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
	case 29: // STATE 45 - m.pml:77 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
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
	case 30: // STATE 46 - m.pml:77 - [snd!DCCP_ACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][46] = 1;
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
	case 31: // STATE 48 - m.pml:78 - [snd!DCCP_DATAACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][48] = 1;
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
	case 32: // STATE 49 - m.pml:79 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][49] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 33: // STATE 51 - m.pml:80 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][51] = 1;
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
	case 34: // STATE 52 - m.pml:80 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][52] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 35: // STATE 54 - m.pml:81 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][54] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 36: // STATE 55 - m.pml:81 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][55] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 37: // STATE 57 - m.pml:82 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][57] = 1;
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
	case 38: // STATE 62 - m.pml:86 - [snd!DCCP_DATA] (0:0:0 - 1)
		IfNotBlocked
		reached[1][62] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 8, 1);
		_m = 2; goto P999; /* 0 */
	case 39: // STATE 63 - m.pml:87 - [snd!DCCP_DATAACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][63] = 1;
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
	case 40: // STATE 64 - m.pml:88 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][64] = 1;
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
	case 41: // STATE 65 - m.pml:89 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][65] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (8 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 8); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 42: // STATE 66 - m.pml:90 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][66] = 1;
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
	case 43: // STATE 67 - m.pml:91 - [((I_am_active==1))] (0:0:1 - 1)
		IfNotBlocked
		reached[1][67] = 1;
		if (!((((int)((P1 *)_this)->I_am_active)==1)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: I_am_active */  (trpt+1)->bup.oval = ((P1 *)_this)->I_am_active;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P1 *)_this)->I_am_active = 0;
		_m = 3; goto P999; /* 0 */
	case 44: // STATE 68 - m.pml:92 - [snd!DCCP_CLOSEREQ] (0:0:0 - 1)
		IfNotBlocked
		reached[1][68] = 1;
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
	case 45: // STATE 70 - m.pml:94 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][70] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 46: // STATE 71 - m.pml:95 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][71] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 47: // STATE 73 - m.pml:97 - [((I_am_active==1))] (0:0:1 - 1)
		IfNotBlocked
		reached[1][73] = 1;
		if (!((((int)((P1 *)_this)->I_am_active)==1)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: I_am_active */  (trpt+1)->bup.oval = ((P1 *)_this)->I_am_active;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P1 *)_this)->I_am_active = 0;
		_m = 3; goto P999; /* 0 */
	case 48: // STATE 74 - m.pml:98 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][74] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 49: // STATE 76 - m.pml:100 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][76] = 1;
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
	case 50: // STATE 77 - m.pml:101 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][77] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 4, 1);
		_m = 2; goto P999; /* 0 */
	case 51: // STATE 83 - m.pml:108 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][83] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (4 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 4); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 52: // STATE 84 - m.pml:109 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][84] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 3, 1);
		_m = 2; goto P999; /* 0 */
	case 53: // STATE 86 - m.pml:111 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][86] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 54: // STATE 88 - m.pml:113 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][88] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 55: // STATE 92 - m.pml:119 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][92] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (3 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 3); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 56: // STATE 94 - m.pml:121 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][94] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */

		 /* PROC Network */
	case 57: // STATE 1 - m.pml:24 - [AtoN?msg] (0:0:1 - 1)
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
	case 58: // STATE 2 - m.pml:26 - [NtoB!msg] (0:0:0 - 1)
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
	case 59: // STATE 5 - m.pml:28 - [BtoN?msg] (0:0:1 - 1)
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
	case 60: // STATE 6 - m.pml:30 - [NtoA!msg] (0:0:0 - 1)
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
	case 61: // STATE 12 - m.pml:33 - [-end-] (0:0:0 - 1)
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

