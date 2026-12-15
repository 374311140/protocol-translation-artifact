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

		 /* CLAIM theta3 */
	case 3: // STATE 1 - _spin_nvr.tmp:3 - [(!(!(((DCCP[2]._p==CLOSEREQ)&&(DCCP[3]._p==CLOSEREQ)))))] (6:0:0 - 1)
		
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
		if (!( !( !(((((int)((P1 *)Pptr(BASE+2))->_p)==191)&&(((int)((P1 *)Pptr(BASE+3))->_p)==191))))))
			continue;
		/* merge: assert(!(!(!(((DCCP[2]._p==CLOSEREQ)&&(DCCP[3]._p==CLOSEREQ))))))(0, 2, 6) */
		reached[3][2] = 1;
		spin_assert( !( !( !(((((int)((P1 *)Pptr(BASE+2))->_p)==191)&&(((int)((P1 *)Pptr(BASE+3))->_p)==191))))), " !( !( !(((DCCP[2]._p==CLOSEREQ)&&(DCCP[3]._p==CLOSEREQ)))))", II, tt, t);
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
	case 5: // STATE 1 - m.pml:184 - [(run Network())] (0:0:0 - 1)
		IfNotBlocked
		reached[2][1] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 2 - m.pml:185 - [(run DCCP(AtoN,NtoA,0))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][2] = 1;
		if (!(addproc(II, 1, 1, now.AtoN, now.NtoA, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 3 - m.pml:186 - [(run DCCP(BtoN,NtoB,1))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 1, now.BtoN, now.NtoB, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 5 - m.pml:189 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[2][5] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC DCCP */
	case 9: // STATE 1 - m.pml:57 - [I_am_active = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[1][1] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 0;
#ifdef VAR_RANGES
		logval("DCCP:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 3 - m.pml:60 - [snd!DCCP_REQUEST] (0:0:0 - 1)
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
	case 11: // STATE 7 - m.pml:64 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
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
	case 12: // STATE 8 - m.pml:64 - [snd!DCCP_RESPONSE] (0:0:0 - 1)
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
	case 13: // STATE 10 - m.pml:65 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][10] = 1;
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
	case 14: // STATE 12 - m.pml:66 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][12] = 1;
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
	case 15: // STATE 13 - m.pml:66 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][13] = 1;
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
	case 16: // STATE 15 - m.pml:67 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][15] = 1;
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
	case 17: // STATE 16 - m.pml:67 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][16] = 1;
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
	case 18: // STATE 18 - m.pml:68 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][18] = 1;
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
	case 19: // STATE 19 - m.pml:68 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][19] = 1;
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
	case 20: // STATE 21 - m.pml:69 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][21] = 1;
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
	case 21: // STATE 22 - m.pml:69 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][22] = 1;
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
	case 22: // STATE 24 - m.pml:70 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][24] = 1;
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
	case 23: // STATE 25 - m.pml:70 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][25] = 1;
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
	case 24: // STATE 27 - m.pml:71 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][27] = 1;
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
	case 25: // STATE 28 - m.pml:71 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][28] = 1;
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
	case 26: // STATE 30 - m.pml:72 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][30] = 1;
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
	case 27: // STATE 31 - m.pml:72 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][31] = 1;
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
	case 28: // STATE 33 - m.pml:73 - [rcv?DCCP_SYNCACK] (0:0:0 - 1)
		reached[1][33] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 29: // STATE 34 - m.pml:73 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][34] = 1;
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
	case 30: // STATE 36 - m.pml:74 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][36] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 31: // STATE 40 - m.pml:77 - [I_am_active = 1] (0:0:1 - 19)
		IfNotBlocked
		reached[1][40] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 1;
#ifdef VAR_RANGES
		logval("DCCP:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 32: // STATE 41 - m.pml:79 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][41] = 1;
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
	case 33: // STATE 42 - m.pml:79 - [snd!DCCP_ACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][42] = 1;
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
	case 34: // STATE 44 - m.pml:80 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][44] = 1;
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
	case 35: // STATE 46 - m.pml:81 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][46] = 1;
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
	case 36: // STATE 47 - m.pml:81 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][47] = 1;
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
	case 37: // STATE 49 - m.pml:82 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
		reached[1][49] = 1;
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
	case 38: // STATE 50 - m.pml:82 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][50] = 1;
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
	case 39: // STATE 52 - m.pml:83 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][52] = 1;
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
	case 40: // STATE 53 - m.pml:83 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][53] = 1;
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
	case 41: // STATE 55 - m.pml:84 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][55] = 1;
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
	case 42: // STATE 56 - m.pml:84 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][56] = 1;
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
	case 43: // STATE 58 - m.pml:85 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][58] = 1;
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
	case 44: // STATE 59 - m.pml:85 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][59] = 1;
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
	case 45: // STATE 61 - m.pml:86 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][61] = 1;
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
	case 46: // STATE 62 - m.pml:86 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][62] = 1;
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
	case 47: // STATE 64 - m.pml:87 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][64] = 1;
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
	case 48: // STATE 65 - m.pml:87 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][65] = 1;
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
	case 49: // STATE 67 - m.pml:88 - [rcv?DCCP_SYNCACK] (0:0:0 - 1)
		reached[1][67] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 50: // STATE 68 - m.pml:88 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][68] = 1;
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
	case 51: // STATE 70 - m.pml:89 - [snd!DCCP_REQUEST] (0:0:0 - 1)
		IfNotBlocked
		reached[1][70] = 1;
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
	case 52: // STATE 72 - m.pml:90 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][72] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 53: // STATE 76 - m.pml:93 - [I_am_active = 0] (0:0:1 - 3)
		IfNotBlocked
		reached[1][76] = 1;
		(trpt+1)->bup.oval = ((int)((P1 *)_this)->I_am_active);
		((P1 *)_this)->I_am_active = 0;
#ifdef VAR_RANGES
		logval("DCCP:I_am_active", ((int)((P1 *)_this)->I_am_active));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 54: // STATE 77 - m.pml:95 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][77] = 1;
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
	case 55: // STATE 79 - m.pml:96 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][79] = 1;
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
	case 56: // STATE 81 - m.pml:97 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
		reached[1][81] = 1;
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
	case 57: // STATE 82 - m.pml:97 - [snd!DCCP_RESPONSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][82] = 1;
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
	case 58: // STATE 83 - m.pml:98 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][83] = 1;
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
	case 59: // STATE 84 - m.pml:98 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][84] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 60: // STATE 85 - m.pml:99 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][85] = 1;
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
	case 61: // STATE 86 - m.pml:99 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][86] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 62: // STATE 87 - m.pml:100 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][87] = 1;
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
	case 63: // STATE 88 - m.pml:100 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][88] = 1;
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
	case 64: // STATE 90 - m.pml:101 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][90] = 1;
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
	case 65: // STATE 91 - m.pml:101 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][91] = 1;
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
	case 66: // STATE 93 - m.pml:102 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][93] = 1;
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
	case 67: // STATE 95 - m.pml:103 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][95] = 1;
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
	case 68: // STATE 96 - m.pml:103 - [snd!DCCP_SYNCACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][96] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 69: // STATE 97 - m.pml:104 - [rcv?DCCP_SYNCACK] (0:0:0 - 1)
		reached[1][97] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 70: // STATE 99 - m.pml:105 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][99] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 71: // STATE 100 - m.pml:107 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][100] = 1;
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
	case 72: // STATE 105 - m.pml:111 - [snd!DCCP_DATA] (0:0:0 - 1)
		IfNotBlocked
		reached[1][105] = 1;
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
	case 73: // STATE 106 - m.pml:112 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][106] = 1;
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
	case 74: // STATE 111 - m.pml:116 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][111] = 1;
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
	case 75: // STATE 112 - m.pml:116 - [snd!DCCP_ACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][112] = 1;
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
	case 76: // STATE 114 - m.pml:117 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][114] = 1;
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
	case 77: // STATE 115 - m.pml:117 - [snd!DCCP_ACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][115] = 1;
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
	case 78: // STATE 117 - m.pml:118 - [snd!DCCP_DATAACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][117] = 1;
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
	case 79: // STATE 118 - m.pml:119 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][118] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 80: // STATE 120 - m.pml:120 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][120] = 1;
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
	case 81: // STATE 121 - m.pml:120 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][121] = 1;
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
	case 82: // STATE 123 - m.pml:121 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][123] = 1;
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
	case 83: // STATE 124 - m.pml:121 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][124] = 1;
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
	case 84: // STATE 126 - m.pml:122 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][126] = 1;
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
	case 85: // STATE 128 - m.pml:123 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][128] = 1;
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
	case 86: // STATE 129 - m.pml:123 - [snd!DCCP_ACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][129] = 1;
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
	case 87: // STATE 130 - m.pml:124 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
		reached[1][130] = 1;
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
	case 88: // STATE 131 - m.pml:124 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][131] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 89: // STATE 132 - m.pml:125 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][132] = 1;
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
	case 90: // STATE 134 - m.pml:126 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][134] = 1;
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
	case 91: // STATE 135 - m.pml:126 - [snd!DCCP_SYNCACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][135] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 92: // STATE 137 - m.pml:127 - [rcv?DCCP_SYNCACK] (0:0:0 - 1)
		reached[1][137] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 93: // STATE 142 - m.pml:131 - [snd!DCCP_DATA] (0:0:0 - 1)
		IfNotBlocked
		reached[1][142] = 1;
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
	case 94: // STATE 143 - m.pml:132 - [snd!DCCP_DATAACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][143] = 1;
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
	case 95: // STATE 144 - m.pml:133 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][144] = 1;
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
	case 96: // STATE 145 - m.pml:134 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][145] = 1;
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
	case 97: // STATE 146 - m.pml:135 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][146] = 1;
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
	case 98: // STATE 147 - m.pml:136 - [((I_am_active==1))] (0:0:1 - 1)
		IfNotBlocked
		reached[1][147] = 1;
		if (!((((int)((P1 *)_this)->I_am_active)==1)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: I_am_active */  (trpt+1)->bup.oval = ((P1 *)_this)->I_am_active;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P1 *)_this)->I_am_active = 0;
		_m = 3; goto P999; /* 0 */
	case 99: // STATE 148 - m.pml:136 - [snd!DCCP_CLOSEREQ] (0:0:0 - 1)
		IfNotBlocked
		reached[1][148] = 1;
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
	case 100: // STATE 150 - m.pml:137 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][150] = 1;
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
	case 101: // STATE 151 - m.pml:137 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][151] = 1;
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
	case 102: // STATE 153 - m.pml:138 - [((I_am_active==1))] (0:0:1 - 1)
		IfNotBlocked
		reached[1][153] = 1;
		if (!((((int)((P1 *)_this)->I_am_active)==1)))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: I_am_active */  (trpt+1)->bup.oval = ((P1 *)_this)->I_am_active;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P1 *)_this)->I_am_active = 0;
		_m = 3; goto P999; /* 0 */
	case 103: // STATE 154 - m.pml:138 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][154] = 1;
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
	case 104: // STATE 156 - m.pml:139 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][156] = 1;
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
	case 105: // STATE 157 - m.pml:139 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][157] = 1;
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
	case 106: // STATE 160 - m.pml:141 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
		reached[1][160] = 1;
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
	case 107: // STATE 161 - m.pml:141 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][161] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 108: // STATE 162 - m.pml:142 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][162] = 1;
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
	case 109: // STATE 163 - m.pml:142 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][163] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 110: // STATE 164 - m.pml:143 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][164] = 1;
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
	case 111: // STATE 166 - m.pml:144 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][166] = 1;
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
	case 112: // STATE 167 - m.pml:144 - [snd!DCCP_SYNCACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][167] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 113: // STATE 168 - m.pml:145 - [rcv?DCCP_SYNCACK] (0:0:0 - 1)
		reached[1][168] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 114: // STATE 172 - m.pml:149 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][172] = 1;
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
	case 115: // STATE 173 - m.pml:149 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][173] = 1;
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
	case 116: // STATE 175 - m.pml:150 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][175] = 1;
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
	case 117: // STATE 177 - m.pml:151 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][177] = 1;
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
	case 118: // STATE 178 - m.pml:152 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][178] = 1;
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
	case 119: // STATE 179 - m.pml:153 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][179] = 1;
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
	case 120: // STATE 180 - m.pml:154 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][180] = 1;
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
	case 121: // STATE 181 - m.pml:155 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
		reached[1][181] = 1;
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
	case 122: // STATE 182 - m.pml:155 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][182] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 123: // STATE 183 - m.pml:156 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][183] = 1;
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
	case 124: // STATE 184 - m.pml:156 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][184] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 125: // STATE 185 - m.pml:157 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][185] = 1;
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
	case 126: // STATE 186 - m.pml:157 - [snd!DCCP_SYNCACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][186] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 127: // STATE 187 - m.pml:158 - [rcv?DCCP_SYNCACK] (0:0:0 - 1)
		reached[1][187] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 128: // STATE 188 - m.pml:159 - [snd!DCCP_CLOSEREQ] (0:0:0 - 1)
		IfNotBlocked
		reached[1][188] = 1;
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
	case 129: // STATE 189 - m.pml:160 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][189] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 130: // STATE 194 - m.pml:164 - [rcv?DCCP_RESET] (0:0:0 - 1)
		reached[1][194] = 1;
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
	case 131: // STATE 196 - m.pml:165 - [rcv?DCCP_CLOSE] (0:0:0 - 1)
		reached[1][196] = 1;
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
	case 132: // STATE 197 - m.pml:165 - [snd!DCCP_RESET] (0:0:0 - 1)
		IfNotBlocked
		reached[1][197] = 1;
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
	case 133: // STATE 199 - m.pml:166 - [rcv?DCCP_DATA] (0:0:0 - 1)
		reached[1][199] = 1;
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
	case 134: // STATE 200 - m.pml:167 - [rcv?DCCP_DATAACK] (0:0:0 - 1)
		reached[1][200] = 1;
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
	case 135: // STATE 201 - m.pml:168 - [rcv?DCCP_ACK] (0:0:0 - 1)
		reached[1][201] = 1;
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
	case 136: // STATE 202 - m.pml:169 - [rcv?DCCP_CLOSEREQ] (0:0:0 - 1)
		reached[1][202] = 1;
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
	case 137: // STATE 203 - m.pml:170 - [rcv?DCCP_REQUEST] (0:0:0 - 1)
		reached[1][203] = 1;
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
	case 138: // STATE 204 - m.pml:170 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][204] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 139: // STATE 205 - m.pml:171 - [rcv?DCCP_RESPONSE] (0:0:0 - 1)
		reached[1][205] = 1;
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
	case 140: // STATE 206 - m.pml:171 - [snd!DCCP_SYNC] (0:0:0 - 1)
		IfNotBlocked
		reached[1][206] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 2); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 2, 1);
		_m = 2; goto P999; /* 0 */
	case 141: // STATE 207 - m.pml:172 - [rcv?DCCP_SYNC] (0:0:0 - 1)
		reached[1][207] = 1;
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
	case 142: // STATE 208 - m.pml:172 - [snd!DCCP_SYNCACK] (0:0:0 - 1)
		IfNotBlocked
		reached[1][208] = 1;
		if (q_full(((P1 *)_this)->snd))
			continue;
#ifdef HAS_CODE
		if (readtrail && gui) {
			char simtmp[64];
			sprintf(simvals, "%d!", ((P1 *)_this)->snd);
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		
		qsend(((P1 *)_this)->snd, 0, 1, 1);
		_m = 2; goto P999; /* 0 */
	case 143: // STATE 209 - m.pml:173 - [rcv?DCCP_SYNCACK] (0:0:0 - 1)
		reached[1][209] = 1;
		if (q_len(((P1 *)_this)->rcv) == 0) continue;

		XX=1;
		if (1 != qrecv(((P1 *)_this)->rcv, 0, 0, 0)) continue;
		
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
		sprintf(simtmp, "%d", 1); strcat(simvals, simtmp);		}
#endif
		;
		_m = 4; goto P999; /* 0 */
	case 144: // STATE 210 - m.pml:174 - [snd!DCCP_CLOSE] (0:0:0 - 1)
		IfNotBlocked
		reached[1][210] = 1;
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
	case 145: // STATE 211 - m.pml:175 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][211] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */

		 /* PROC Network */
	case 146: // STATE 1 - m.pml:41 - [AtoN?msg] (0:0:1 - 1)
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
	case 147: // STATE 2 - m.pml:43 - [NtoB!msg] (0:0:0 - 1)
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
	case 148: // STATE 7 - m.pml:46 - [BtoN?msg] (0:0:1 - 1)
		reached[0][7] = 1;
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
	case 149: // STATE 8 - m.pml:48 - [NtoA!msg] (0:0:0 - 1)
		IfNotBlocked
		reached[0][8] = 1;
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
	case 150: // STATE 16 - m.pml:52 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[0][16] = 1;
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

