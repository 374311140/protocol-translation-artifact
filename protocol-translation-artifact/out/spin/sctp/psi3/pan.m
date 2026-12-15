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

		 /* CLAIM psi3 */
	case 3: // STATE 1 - _spin_nvr.tmp:3 - [(((!(!((st[0]==8)))&&!(((st[0]==9)||(st[0]==0))))&&!((st[0]==8))))] (0:0:0 - 1)
		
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
		reached[4][1] = 1;
		if (!((( !( !((now.st[0]==8)))&& !(((now.st[0]==9)||(now.st[0]==0))))&& !((now.st[0]==8)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 3 - _spin_nvr.tmp:4 - [(((!(!((st[0]==8)))&&!(((st[0]==9)||(st[0]==0))))&&!((st[0]==8))))] (12:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported3 = 0;
			if (verbose && !reported3)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported3 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported3 = 0;
			if (verbose && !reported3)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported3 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][3] = 1;
		if (!((( !( !((now.st[0]==8)))&& !(((now.st[0]==9)||(now.st[0]==0))))&& !((now.st[0]==8)))))
			continue;
		/* merge: assert(!(((!(!((st[0]==8)))&&!(((st[0]==9)||(st[0]==0))))&&!((st[0]==8)))))(0, 4, 12) */
		reached[4][4] = 1;
		spin_assert( !((( !( !((now.st[0]==8)))&& !(((now.st[0]==9)||(now.st[0]==0))))&& !((now.st[0]==8)))), " !((( !( !((st[0]==8)))&& !(((st[0]==9)||(st[0]==0))))&& !((st[0]==8))))", II, tt, t);
		/* merge: .(goto)(0, 13, 12) */
		reached[4][13] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 5: // STATE 6 - _spin_nvr.tmp:5 - [((!(!((st[0]==8)))&&!(((st[0]==9)||(st[0]==0)))))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported6 = 0;
			if (verbose && !reported6)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported6 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported6 = 0;
			if (verbose && !reported6)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported6 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][6] = 1;
		if (!(( !( !((now.st[0]==8)))&& !(((now.st[0]==9)||(now.st[0]==0))))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 8 - _spin_nvr.tmp:6 - [(((!(!((st[0]==8)))&&!(((st[0]==9)||(st[0]==0))))&&!((st[0]==8))))] (0:0:0 - 1)
		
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
		reached[4][8] = 1;
		if (!((( !( !((now.st[0]==8)))&& !(((now.st[0]==9)||(now.st[0]==0))))&& !((now.st[0]==8)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 15 - _spin_nvr.tmp:11 - [(!(((st[0]==9)||(st[0]==0))))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported15 = 0;
			if (verbose && !reported15)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported15 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported15 = 0;
			if (verbose && !reported15)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported15 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][15] = 1;
		if (!( !(((now.st[0]==9)||(now.st[0]==0)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 17 - _spin_nvr.tmp:12 - [((!(((st[0]==9)||(st[0]==0)))&&!((st[0]==8))))] (20:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported17 = 0;
			if (verbose && !reported17)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported17 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported17 = 0;
			if (verbose && !reported17)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported17 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][17] = 1;
		if (!(( !(((now.st[0]==9)||(now.st[0]==0)))&& !((now.st[0]==8)))))
			continue;
		/* merge: assert(!((!(((st[0]==9)||(st[0]==0)))&&!((st[0]==8)))))(0, 18, 20) */
		reached[4][18] = 1;
		spin_assert( !(( !(((now.st[0]==9)||(now.st[0]==0)))&& !((now.st[0]==8)))), " !(( !(((st[0]==9)||(st[0]==0)))&& !((st[0]==8))))", II, tt, t);
		/* merge: .(goto)(0, 21, 20) */
		reached[4][21] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 9: // STATE 23 - _spin_nvr.tmp:16 - [(!((st[0]==8)))] (28:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported23 = 0;
			if (verbose && !reported23)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported23 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported23 = 0;
			if (verbose && !reported23)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported23 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][23] = 1;
		if (!( !((now.st[0]==8))))
			continue;
		/* merge: assert(!(!((st[0]==8))))(0, 24, 28) */
		reached[4][24] = 1;
		spin_assert( !( !((now.st[0]==8))), " !( !((st[0]==8)))", II, tt, t);
		/* merge: .(goto)(0, 29, 28) */
		reached[4][29] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 10: // STATE 31 - _spin_nvr.tmp:21 - [((!(((st[0]==9)||(st[0]==0)))&&!((st[0]==8))))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported31 = 0;
			if (verbose && !reported31)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported31 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported31 = 0;
			if (verbose && !reported31)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported31 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][31] = 1;
		if (!(( !(((now.st[0]==9)||(now.st[0]==0)))&& !((now.st[0]==8)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 11: // STATE 33 - _spin_nvr.tmp:22 - [((!(((st[0]==9)||(st[0]==0)))&&!((st[0]==8))))] (40:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported33 = 0;
			if (verbose && !reported33)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported33 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported33 = 0;
			if (verbose && !reported33)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported33 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][33] = 1;
		if (!(( !(((now.st[0]==9)||(now.st[0]==0)))&& !((now.st[0]==8)))))
			continue;
		/* merge: assert(!((!(((st[0]==9)||(st[0]==0)))&&!((st[0]==8)))))(0, 34, 40) */
		reached[4][34] = 1;
		spin_assert( !(( !(((now.st[0]==9)||(now.st[0]==0)))&& !((now.st[0]==8)))), " !(( !(((st[0]==9)||(st[0]==0)))&& !((st[0]==8))))", II, tt, t);
		/* merge: .(goto)(0, 41, 40) */
		reached[4][41] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 12: // STATE 36 - _spin_nvr.tmp:23 - [(!(((st[0]==9)||(st[0]==0))))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported36 = 0;
			if (verbose && !reported36)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported36 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported36 = 0;
			if (verbose && !reported36)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported36 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][36] = 1;
		if (!( !(((now.st[0]==9)||(now.st[0]==0)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 13: // STATE 38 - _spin_nvr.tmp:24 - [((!(((st[0]==9)||(st[0]==0)))&&!((st[0]==8))))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported38 = 0;
			if (verbose && !reported38)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported38 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported38 = 0;
			if (verbose && !reported38)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported38 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][38] = 1;
		if (!(( !(((now.st[0]==9)||(now.st[0]==0)))&& !((now.st[0]==8)))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 43 - _spin_nvr.tmp:28 - [(!((st[0]==8)))] (48:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported43 = 0;
			if (verbose && !reported43)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported43 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported43 = 0;
			if (verbose && !reported43)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported43 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][43] = 1;
		if (!( !((now.st[0]==8))))
			continue;
		/* merge: assert(!(!((st[0]==8))))(0, 44, 48) */
		reached[4][44] = 1;
		spin_assert( !( !((now.st[0]==8))), " !( !((st[0]==8)))", II, tt, t);
		/* merge: .(goto)(0, 49, 48) */
		reached[4][49] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 15: // STATE 52 - _spin_nvr.tmp:33 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported52 = 0;
			if (verbose && !reported52)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported52 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported52 = 0;
			if (verbose && !reported52)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported52 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[4][52] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC :init: */
	case 16: // STATE 1 - m.pml:133 - [(run NetworkAB())] (0:0:0 - 1)
		IfNotBlocked
		reached[3][1] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 17: // STATE 2 - m.pml:134 - [(run NetworkBA())] (0:0:0 - 1)
		IfNotBlocked
		reached[3][2] = 1;
		if (!(addproc(II, 1, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 18: // STATE 3 - m.pml:135 - [(run SCTP(AtoN,NtoA,0,1))] (0:0:0 - 1)
		IfNotBlocked
		reached[3][3] = 1;
		if (!(addproc(II, 1, 2, now.AtoN, now.NtoA, 0, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 19: // STATE 4 - m.pml:136 - [(run SCTP(BtoN,NtoB,1,0))] (0:0:0 - 1)
		IfNotBlocked
		reached[3][4] = 1;
		if (!(addproc(II, 1, 2, now.BtoN, now.NtoB, 1, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 20: // STATE 6 - m.pml:139 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[3][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC SCTP */
	case 21: // STATE 1 - m.pml:46 - [st[i] = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[2][1] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 0;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 22: // STATE 2 - m.pml:47 - [outstanding = 0] (0:15:2 - 1)
		IfNotBlocked
		reached[2][2] = 1;
		(trpt+1)->bup.ovals = grab_ints(2);
		(trpt+1)->bup.ovals[0] = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		/* merge: data_sent = 0(15, 3, 15) */
		reached[2][3] = 1;
		(trpt+1)->bup.ovals[1] = ((int)((P2 *)_this)->data_sent);
		((P2 *)_this)->data_sent = 0;
#ifdef VAR_RANGES
		logval("SCTP:data_sent", ((int)((P2 *)_this)->data_sent));
#endif
		;
		_m = 3; goto P999; /* 1 */
	case 23: // STATE 4 - m.pml:50 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 24: // STATE 6 - m.pml:51 - [rcv?SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 25: // STATE 7 - m.pml:51 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 26: // STATE 10 - m.pml:53 - [(!(is_active))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][10] = 1;
		if (!( !(((int)((P2 *)_this)->is_active))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 27: // STATE 12 - m.pml:54 - [(is_active)] (0:0:0 - 1)
		IfNotBlocked
		reached[2][12] = 1;
		if (!(((int)((P2 *)_this)->is_active)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 28: // STATE 13 - m.pml:54 - [snd!INIT] (0:0:0 - 1)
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
	case 29: // STATE 17 - m.pml:58 - [st[i] = 1] (0:0:1 - 9)
		IfNotBlocked
		reached[2][17] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 1;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 30: // STATE 18 - m.pml:60 - [rcv?INIT] (0:0:0 - 1)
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
	case 31: // STATE 19 - m.pml:60 - [snd!INIT_ACK] (0:0:0 - 1)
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
	case 32: // STATE 21 - m.pml:61 - [rcv?COOKIE_ECHO] (0:0:0 - 1)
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
	case 33: // STATE 22 - m.pml:61 - [snd!COOKIE_ACK] (0:0:0 - 1)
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
	case 34: // STATE 24 - m.pml:62 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 35: // STATE 26 - m.pml:63 - [rcv?SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 36: // STATE 27 - m.pml:63 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 37: // STATE 31 - m.pml:67 - [st[i] = 2] (0:0:1 - 9)
		IfNotBlocked
		reached[2][31] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 2;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 38: // STATE 32 - m.pml:69 - [rcv?INIT_ACK] (0:0:0 - 1)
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
	case 39: // STATE 33 - m.pml:69 - [snd!COOKIE_ECHO] (0:0:0 - 1)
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
	case 40: // STATE 35 - m.pml:70 - [rcv?INIT] (0:0:0 - 1)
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
	case 41: // STATE 36 - m.pml:70 - [snd!INIT_ACK] (0:0:0 - 1)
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
	case 42: // STATE 38 - m.pml:71 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 43: // STATE 40 - m.pml:72 - [rcv?SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 44: // STATE 44 - m.pml:76 - [st[i] = 4] (0:0:1 - 11)
		IfNotBlocked
		reached[2][44] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 4;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 45: // STATE 45 - m.pml:78 - [rcv?COOKIE_ACK] (0:0:0 - 1)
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
	case 46: // STATE 47 - m.pml:79 - [rcv?INIT] (0:0:0 - 1)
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
	case 47: // STATE 48 - m.pml:79 - [snd!INIT_ACK] (0:0:0 - 1)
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
	case 48: // STATE 50 - m.pml:80 - [rcv?INIT_ACK] (0:0:0 - 1)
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
	case 49: // STATE 52 - m.pml:81 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 50: // STATE 54 - m.pml:82 - [rcv?SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 51: // STATE 58 - m.pml:86 - [st[i] = 5] (0:0:1 - 5)
		IfNotBlocked
		reached[2][58] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 5;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 52: // STATE 59 - m.pml:88 - [(!(data_sent))] (0:0:1 - 1)
		IfNotBlocked
		reached[2][59] = 1;
		if (!( !(((int)((P2 *)_this)->data_sent))))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: data_sent */  (trpt+1)->bup.oval = ((P2 *)_this)->data_sent;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P2 *)_this)->data_sent = 0;
		_m = 3; goto P999; /* 0 */
	case 53: // STATE 60 - m.pml:88 - [snd!DATA] (0:0:0 - 1)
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
	case 54: // STATE 61 - m.pml:88 - [outstanding = 1] (0:72:2 - 1)
		IfNotBlocked
		reached[2][61] = 1;
		(trpt+1)->bup.ovals = grab_ints(2);
		(trpt+1)->bup.ovals[0] = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 1;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		/* merge: data_sent = 1(72, 62, 72) */
		reached[2][62] = 1;
		(trpt+1)->bup.ovals[1] = ((int)((P2 *)_this)->data_sent);
		((P2 *)_this)->data_sent = 1;
#ifdef VAR_RANGES
		logval("SCTP:data_sent", ((int)((P2 *)_this)->data_sent));
#endif
		;
		/* merge: .(goto)(0, 73, 72) */
		reached[2][73] = 1;
		;
		_m = 3; goto P999; /* 2 */
	case 55: // STATE 63 - m.pml:89 - [rcv?DATA] (0:0:0 - 1)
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
	case 56: // STATE 64 - m.pml:89 - [snd!SACK] (0:0:0 - 1)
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
	case 57: // STATE 65 - m.pml:90 - [rcv?SACK] (0:0:0 - 1)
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
	case 58: // STATE 66 - m.pml:90 - [outstanding = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[2][66] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 59: // STATE 68 - m.pml:92 - [(!(outstanding))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][68] = 1;
		if (!( !(((int)((P2 *)_this)->outstanding))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 60: // STATE 70 - m.pml:93 - [rcv?SHUTDOWN] (0:0:0 - 1)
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
	case 61: // STATE 75 - m.pml:97 - [st[i] = 6] (0:0:1 - 7)
		IfNotBlocked
		reached[2][75] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 6;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 62: // STATE 76 - m.pml:99 - [rcv?SACK] (0:0:0 - 1)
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
	case 63: // STATE 77 - m.pml:99 - [outstanding = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[2][77] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 64: // STATE 79 - m.pml:100 - [rcv?DATA] (0:0:0 - 1)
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
	case 65: // STATE 80 - m.pml:100 - [snd!SACK] (0:0:0 - 1)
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
	case 66: // STATE 82 - m.pml:101 - [(!(outstanding))] (0:0:1 - 1)
		IfNotBlocked
		reached[2][82] = 1;
		if (!( !(((int)((P2 *)_this)->outstanding))))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: outstanding */  (trpt+1)->bup.oval = ((P2 *)_this)->outstanding;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P2 *)_this)->outstanding = 0;
		_m = 3; goto P999; /* 0 */
	case 67: // STATE 83 - m.pml:101 - [snd!SHUTDOWN] (0:0:0 - 1)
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
	case 68: // STATE 87 - m.pml:105 - [st[i] = 7] (0:0:1 - 7)
		IfNotBlocked
		reached[2][87] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 7;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 69: // STATE 88 - m.pml:107 - [rcv?SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 70: // STATE 89 - m.pml:107 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 71: // STATE 91 - m.pml:108 - [rcv?SHUTDOWN] (0:0:0 - 1)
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
	case 72: // STATE 92 - m.pml:108 - [snd!SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 73: // STATE 94 - m.pml:110 - [rcv?DATA] (0:0:0 - 1)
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
	case 74: // STATE 95 - m.pml:110 - [snd!SACK] (0:0:0 - 1)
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
	case 75: // STATE 97 - m.pml:111 - [rcv?SACK] (0:0:0 - 1)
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
	case 76: // STATE 101 - m.pml:115 - [st[i] = 8] (0:0:1 - 7)
		IfNotBlocked
		reached[2][101] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 8;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 77: // STATE 102 - m.pml:117 - [rcv?SACK] (0:0:0 - 1)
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
	case 78: // STATE 103 - m.pml:117 - [outstanding = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[2][103] = 1;
		(trpt+1)->bup.oval = ((int)((P2 *)_this)->outstanding);
		((P2 *)_this)->outstanding = 0;
#ifdef VAR_RANGES
		logval("SCTP:outstanding", ((int)((P2 *)_this)->outstanding));
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 79: // STATE 105 - m.pml:118 - [rcv?DATA] (0:0:0 - 1)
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
	case 80: // STATE 106 - m.pml:118 - [snd!SACK] (0:0:0 - 1)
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
	case 81: // STATE 108 - m.pml:119 - [(!(outstanding))] (0:0:1 - 1)
		IfNotBlocked
		reached[2][108] = 1;
		if (!( !(((int)((P2 *)_this)->outstanding))))
			continue;
		if (TstOnly) return 1; /* TT */
		/* dead 1: outstanding */  (trpt+1)->bup.oval = ((P2 *)_this)->outstanding;
#ifdef HAS_CODE
		if (!readtrail)
#endif
			((P2 *)_this)->outstanding = 0;
		_m = 3; goto P999; /* 0 */
	case 82: // STATE 109 - m.pml:119 - [snd!SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 83: // STATE 113 - m.pml:123 - [st[i] = 9] (0:0:1 - 7)
		IfNotBlocked
		reached[2][113] = 1;
		(trpt+1)->bup.oval = now.st[ Index(((P2 *)_this)->i, 2) ];
		now.st[ Index(((P2 *)_this)->i, 2) ] = 9;
#ifdef VAR_RANGES
		logval("st[SCTP:i]", now.st[ Index(((P2 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 84: // STATE 114 - m.pml:125 - [rcv?SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 85: // STATE 116 - m.pml:126 - [rcv?SHUTDOWN] (0:0:0 - 1)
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
	case 86: // STATE 117 - m.pml:126 - [snd!SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 87: // STATE 119 - m.pml:127 - [rcv?SHUTDOWN_ACK] (0:0:0 - 1)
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
	case 88: // STATE 120 - m.pml:127 - [snd!SHUTDOWN_COMPLETE] (0:0:0 - 1)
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
	case 89: // STATE 124 - m.pml:129 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[2][124] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC NetworkBA */
	case 90: // STATE 1 - m.pml:37 - [BtoN?msg] (0:0:1 - 1)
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
	case 91: // STATE 2 - m.pml:37 - [NtoA!msg] (0:0:0 - 1)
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
	case 92: // STATE 6 - m.pml:39 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[1][6] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC NetworkAB */
	case 93: // STATE 1 - m.pml:30 - [AtoN?msg] (0:0:1 - 1)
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
	case 94: // STATE 2 - m.pml:30 - [NtoB!msg] (0:0:0 - 1)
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
	case 95: // STATE 6 - m.pml:32 - [-end-] (0:0:0 - 1)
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

