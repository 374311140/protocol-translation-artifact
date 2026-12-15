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

		 /* CLAIM phi3 */
	case 3: // STATE 1 - _spin_nvr.tmp:3 - [((!(!((state[0]==3)))&&!((((state[0]==4)||(state[0]==5))||(state[0]==0)))))] (0:0:0 - 1)
		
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
		if (!(( !( !((now.state[0]==3)))&& !((((now.state[0]==4)||(now.state[0]==5))||(now.state[0]==0))))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 8 - _spin_nvr.tmp:8 - [(!((((state[0]==4)||(state[0]==5))||(state[0]==0))))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported8 = 0;
			if (verbose && !reported8)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported8 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported8 = 0;
			if (verbose && !reported8)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported8 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][8] = 1;
		if (!( !((((now.state[0]==4)||(now.state[0]==5))||(now.state[0]==0)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 13 - _spin_nvr.tmp:10 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported13 = 0;
			if (verbose && !reported13)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported13 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported13 = 0;
			if (verbose && !reported13)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported13 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][13] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC :init: */
	case 6: // STATE 1 - m.pml:120 - [state[0] = 0] (0:3:2 - 1)
		IfNotBlocked
		reached[2][1] = 1;
		(trpt+1)->bup.ovals = grab_ints(2);
		(trpt+1)->bup.ovals[0] = now.state[0];
		now.state[0] = 0;
#ifdef VAR_RANGES
		logval("state[0]", now.state[0]);
#endif
		;
		/* merge: state[1] = 0(3, 2, 3) */
		reached[2][2] = 1;
		(trpt+1)->bup.ovals[1] = now.state[1];
		now.state[1] = 0;
#ifdef VAR_RANGES
		logval("state[1]", now.state[1]);
#endif
		;
		_m = 3; goto P999; /* 1 */
	case 7: // STATE 3 - m.pml:122 - [(run TCP(AtoN,NtoA,0))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 1, now.AtoN, now.NtoA, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 4 - m.pml:123 - [(run TCP(BtoN,NtoB,1))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][4] = 1;
		if (!(addproc(II, 1, 1, now.BtoN, now.NtoB, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 9: // STATE 5 - m.pml:124 - [(run Network())] (0:0:0 - 1)
		IfNotBlocked
		reached[2][5] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 7 - m.pml:127 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[2][7] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC TCP */
	case 11: // STATE 1 - m.pml:47 - [state[i] = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[1][1] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 0;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 3 - m.pml:52 - [snd!SYN] (0:0:0 - 1)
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
	case 13: // STATE 7 - m.pml:57 - [state[i] = 1] (0:0:1 - 2)
		IfNotBlocked
		reached[1][7] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 1;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 8 - m.pml:59 - [rcv?SYN] (0:0:0 - 1)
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
	case 15: // STATE 9 - m.pml:59 - [snd!SYN] (0:0:0 - 1)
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
	case 16: // STATE 10 - m.pml:60 - [snd!ACK] (0:0:0 - 1)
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
	case 17: // STATE 12 - m.pml:62 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][12] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 18: // STATE 16 - m.pml:66 - [state[i] = 2] (0:0:1 - 3)
		IfNotBlocked
		reached[1][16] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 2;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 19: // STATE 17 - m.pml:68 - [rcv?SYN] (0:0:0 - 1)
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
	case 20: // STATE 18 - m.pml:71 - [rcv?ACK] (0:0:0 - 1)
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
	case 21: // STATE 19 - m.pml:71 - [snd!ACK] (0:0:0 - 1)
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
	case 22: // STATE 21 - m.pml:73 - [snd!ACK] (0:0:0 - 1)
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
	case 23: // STATE 25 - m.pml:75 - [rcv?ACK] (0:0:0 - 1)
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
	case 24: // STATE 26 - m.pml:75 - [rcv?SYN] (0:0:0 - 1)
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
	case 25: // STATE 27 - m.pml:75 - [snd!ACK] (0:0:0 - 1)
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
	case 26: // STATE 29 - m.pml:77 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][29] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 27: // STATE 33 - m.pml:80 - [state[i] = 3] (0:0:1 - 6)
		IfNotBlocked
		reached[1][33] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 3;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 28: // STATE 34 - m.pml:81 - [rcv?ACK] (0:0:0 - 1)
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
	case 29: // STATE 36 - m.pml:84 - [state[i] = 4] (0:0:1 - 6)
		IfNotBlocked
		reached[1][36] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 4;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 30: // STATE 37 - m.pml:87 - [snd!FIN] (0:0:0 - 1)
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
	case 31: // STATE 39 - m.pml:89 - [rcv?FIN] (0:0:0 - 1)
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
	case 32: // STATE 40 - m.pml:89 - [snd!ACK] (0:0:0 - 1)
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
	case 33: // STATE 44 - m.pml:92 - [state[i] = 5] (0:0:1 - 3)
		IfNotBlocked
		reached[1][44] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 5;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 34: // STATE 45 - m.pml:95 - [rcv?FIN] (0:0:0 - 1)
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
	case 35: // STATE 46 - m.pml:95 - [snd!ACK] (0:0:0 - 1)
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
	case 36: // STATE 48 - m.pml:97 - [rcv?ACK] (0:0:0 - 1)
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
	case 37: // STATE 52 - m.pml:100 - [state[i] = 6] (0:0:1 - 3)
		IfNotBlocked
		reached[1][52] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 6;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 38: // STATE 53 - m.pml:101 - [snd!FIN] (0:0:0 - 1)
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
	case 39: // STATE 55 - m.pml:103 - [state[i] = 7] (0:0:1 - 2)
		IfNotBlocked
		reached[1][55] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 7;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 40: // STATE 56 - m.pml:104 - [rcv?FIN] (0:0:0 - 1)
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
	case 41: // STATE 57 - m.pml:104 - [snd!ACK] (0:0:0 - 1)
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
	case 42: // STATE 59 - m.pml:106 - [state[i] = 8] (0:0:1 - 2)
		IfNotBlocked
		reached[1][59] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 8;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 43: // STATE 60 - m.pml:107 - [rcv?ACK] (0:0:0 - 1)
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
	case 44: // STATE 62 - m.pml:109 - [state[i] = 9] (0:0:1 - 2)
		IfNotBlocked
		reached[1][62] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 9;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 45: // STATE 63 - m.pml:110 - [rcv?ACK] (0:0:0 - 1)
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
	case 46: // STATE 65 - m.pml:112 - [state[i] = 10] (0:0:1 - 4)
		IfNotBlocked
		reached[1][65] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 10;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 47: // STATE 68 - m.pml:116 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[1][68] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Network */
	case 48: // STATE 1 - m.pml:33 - [AtoN?msg] (0:0:1 - 1)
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
	case 49: // STATE 2 - m.pml:35 - [NtoB!msg] (0:0:0 - 1)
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
	case 50: // STATE 5 - m.pml:37 - [BtoN?msg] (0:0:1 - 1)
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
	case 51: // STATE 6 - m.pml:39 - [NtoA!msg] (0:0:0 - 1)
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
	case 52: // STATE 12 - m.pml:42 - [-end-] (0:0:0 - 1)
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

