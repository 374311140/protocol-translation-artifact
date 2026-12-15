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

		 /* CLAIM phi2 */
	case 3: // STATE 1 - _spin_nvr.tmp:3 - [(((state[0]==9)&&(state[1]==9)))] (0:0:0 - 1)
		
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
		if (!(((now.state[0]==9)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 4: // STATE 3 - _spin_nvr.tmp:4 - [(((state[0]==9)&&(state[1]==8)))] (0:0:0 - 1)
		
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
		reached[3][3] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 5: // STATE 5 - _spin_nvr.tmp:5 - [(((state[0]==9)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported5 = 0;
			if (verbose && !reported5)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported5 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported5 = 0;
			if (verbose && !reported5)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported5 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][5] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 6: // STATE 7 - _spin_nvr.tmp:6 - [(((state[0]==9)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported7 = 0;
			if (verbose && !reported7)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported7 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported7 = 0;
			if (verbose && !reported7)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported7 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][7] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 7: // STATE 9 - _spin_nvr.tmp:7 - [(((state[0]==9)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported9 = 0;
			if (verbose && !reported9)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported9 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported9 = 0;
			if (verbose && !reported9)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported9 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][9] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 8: // STATE 11 - _spin_nvr.tmp:8 - [(((state[0]==9)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported11 = 0;
			if (verbose && !reported11)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported11 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported11 = 0;
			if (verbose && !reported11)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported11 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][11] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 9: // STATE 13 - _spin_nvr.tmp:9 - [(((state[0]==9)&&(state[1]==3)))] (0:0:0 - 1)
		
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
		if (!(((now.state[0]==9)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 10: // STATE 15 - _spin_nvr.tmp:10 - [(((state[0]==9)&&(state[1]==2)))] (0:0:0 - 1)
		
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
		reached[3][15] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 11: // STATE 17 - _spin_nvr.tmp:11 - [(((state[0]==9)&&(state[1]==10)))] (0:0:0 - 1)
		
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
		reached[3][17] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 12: // STATE 19 - _spin_nvr.tmp:12 - [(((state[0]==8)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported19 = 0;
			if (verbose && !reported19)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported19 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported19 = 0;
			if (verbose && !reported19)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported19 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][19] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 13: // STATE 21 - _spin_nvr.tmp:13 - [(((state[0]==8)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported21 = 0;
			if (verbose && !reported21)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported21 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported21 = 0;
			if (verbose && !reported21)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported21 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][21] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 14: // STATE 23 - _spin_nvr.tmp:14 - [(((state[0]==8)&&(state[1]==7)))] (0:0:0 - 1)
		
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
		reached[3][23] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 15: // STATE 25 - _spin_nvr.tmp:15 - [(((state[0]==8)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported25 = 0;
			if (verbose && !reported25)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported25 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported25 = 0;
			if (verbose && !reported25)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported25 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][25] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 16: // STATE 27 - _spin_nvr.tmp:16 - [(((state[0]==8)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported27 = 0;
			if (verbose && !reported27)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported27 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported27 = 0;
			if (verbose && !reported27)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported27 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][27] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 17: // STATE 29 - _spin_nvr.tmp:17 - [(((state[0]==8)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported29 = 0;
			if (verbose && !reported29)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported29 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported29 = 0;
			if (verbose && !reported29)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported29 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][29] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 18: // STATE 31 - _spin_nvr.tmp:18 - [(((state[0]==8)&&(state[1]==3)))] (0:0:0 - 1)
		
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
		reached[3][31] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 19: // STATE 33 - _spin_nvr.tmp:19 - [(((state[0]==8)&&(state[1]==2)))] (0:0:0 - 1)
		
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
		reached[3][33] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 20: // STATE 35 - _spin_nvr.tmp:20 - [(((state[0]==8)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported35 = 0;
			if (verbose && !reported35)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported35 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported35 = 0;
			if (verbose && !reported35)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported35 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][35] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 21: // STATE 37 - _spin_nvr.tmp:21 - [(((state[0]==7)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported37 = 0;
			if (verbose && !reported37)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported37 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported37 = 0;
			if (verbose && !reported37)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported37 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][37] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 22: // STATE 39 - _spin_nvr.tmp:22 - [(((state[0]==7)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported39 = 0;
			if (verbose && !reported39)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported39 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported39 = 0;
			if (verbose && !reported39)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported39 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][39] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 23: // STATE 41 - _spin_nvr.tmp:23 - [(((state[0]==7)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported41 = 0;
			if (verbose && !reported41)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported41 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported41 = 0;
			if (verbose && !reported41)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported41 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][41] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 24: // STATE 43 - _spin_nvr.tmp:24 - [(((state[0]==7)&&(state[1]==6)))] (0:0:0 - 1)
		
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
		reached[3][43] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 25: // STATE 45 - _spin_nvr.tmp:25 - [(((state[0]==7)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported45 = 0;
			if (verbose && !reported45)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported45 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported45 = 0;
			if (verbose && !reported45)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported45 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][45] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 26: // STATE 47 - _spin_nvr.tmp:26 - [(((state[0]==7)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported47 = 0;
			if (verbose && !reported47)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported47 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported47 = 0;
			if (verbose && !reported47)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported47 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][47] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 27: // STATE 49 - _spin_nvr.tmp:27 - [(((state[0]==7)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported49 = 0;
			if (verbose && !reported49)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported49 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported49 = 0;
			if (verbose && !reported49)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported49 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][49] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 28: // STATE 51 - _spin_nvr.tmp:28 - [(((state[0]==7)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported51 = 0;
			if (verbose && !reported51)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported51 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported51 = 0;
			if (verbose && !reported51)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported51 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][51] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 29: // STATE 53 - _spin_nvr.tmp:29 - [(((state[0]==7)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported53 = 0;
			if (verbose && !reported53)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported53 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported53 = 0;
			if (verbose && !reported53)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported53 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][53] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 30: // STATE 55 - _spin_nvr.tmp:30 - [(((state[0]==6)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported55 = 0;
			if (verbose && !reported55)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported55 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported55 = 0;
			if (verbose && !reported55)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported55 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][55] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 31: // STATE 57 - _spin_nvr.tmp:31 - [(((state[0]==6)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported57 = 0;
			if (verbose && !reported57)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported57 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported57 = 0;
			if (verbose && !reported57)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported57 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][57] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 32: // STATE 59 - _spin_nvr.tmp:32 - [(((state[0]==6)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported59 = 0;
			if (verbose && !reported59)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported59 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported59 = 0;
			if (verbose && !reported59)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported59 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][59] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 33: // STATE 61 - _spin_nvr.tmp:33 - [(((state[0]==6)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported61 = 0;
			if (verbose && !reported61)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported61 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported61 = 0;
			if (verbose && !reported61)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported61 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][61] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 34: // STATE 63 - _spin_nvr.tmp:34 - [(((state[0]==6)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported63 = 0;
			if (verbose && !reported63)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported63 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported63 = 0;
			if (verbose && !reported63)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported63 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][63] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 35: // STATE 65 - _spin_nvr.tmp:35 - [(((state[0]==6)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported65 = 0;
			if (verbose && !reported65)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported65 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported65 = 0;
			if (verbose && !reported65)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported65 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][65] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 36: // STATE 67 - _spin_nvr.tmp:36 - [(((state[0]==6)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported67 = 0;
			if (verbose && !reported67)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported67 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported67 = 0;
			if (verbose && !reported67)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported67 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][67] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 37: // STATE 69 - _spin_nvr.tmp:37 - [(((state[0]==6)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported69 = 0;
			if (verbose && !reported69)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported69 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported69 = 0;
			if (verbose && !reported69)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported69 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][69] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 38: // STATE 71 - _spin_nvr.tmp:38 - [(((state[0]==6)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported71 = 0;
			if (verbose && !reported71)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported71 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported71 = 0;
			if (verbose && !reported71)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported71 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][71] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 39: // STATE 73 - _spin_nvr.tmp:39 - [(((state[0]==5)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported73 = 0;
			if (verbose && !reported73)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported73 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported73 = 0;
			if (verbose && !reported73)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported73 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][73] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 40: // STATE 75 - _spin_nvr.tmp:40 - [(((state[0]==5)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported75 = 0;
			if (verbose && !reported75)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported75 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported75 = 0;
			if (verbose && !reported75)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported75 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][75] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 41: // STATE 77 - _spin_nvr.tmp:41 - [(((state[0]==5)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported77 = 0;
			if (verbose && !reported77)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported77 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported77 = 0;
			if (verbose && !reported77)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported77 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][77] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 42: // STATE 79 - _spin_nvr.tmp:42 - [(((state[0]==5)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported79 = 0;
			if (verbose && !reported79)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported79 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported79 = 0;
			if (verbose && !reported79)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported79 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][79] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 43: // STATE 81 - _spin_nvr.tmp:43 - [(((state[0]==5)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported81 = 0;
			if (verbose && !reported81)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported81 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported81 = 0;
			if (verbose && !reported81)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported81 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][81] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 44: // STATE 83 - _spin_nvr.tmp:44 - [(((state[0]==5)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported83 = 0;
			if (verbose && !reported83)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported83 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported83 = 0;
			if (verbose && !reported83)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported83 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][83] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 45: // STATE 85 - _spin_nvr.tmp:45 - [(((state[0]==5)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported85 = 0;
			if (verbose && !reported85)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported85 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported85 = 0;
			if (verbose && !reported85)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported85 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][85] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 46: // STATE 87 - _spin_nvr.tmp:46 - [(((state[0]==5)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported87 = 0;
			if (verbose && !reported87)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported87 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported87 = 0;
			if (verbose && !reported87)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported87 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][87] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 47: // STATE 89 - _spin_nvr.tmp:47 - [(((state[0]==5)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported89 = 0;
			if (verbose && !reported89)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported89 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported89 = 0;
			if (verbose && !reported89)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported89 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][89] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 48: // STATE 91 - _spin_nvr.tmp:48 - [(((state[0]==4)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported91 = 0;
			if (verbose && !reported91)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported91 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported91 = 0;
			if (verbose && !reported91)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported91 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][91] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 49: // STATE 93 - _spin_nvr.tmp:49 - [(((state[0]==4)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported93 = 0;
			if (verbose && !reported93)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported93 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported93 = 0;
			if (verbose && !reported93)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported93 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][93] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 50: // STATE 95 - _spin_nvr.tmp:50 - [(((state[0]==4)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported95 = 0;
			if (verbose && !reported95)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported95 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported95 = 0;
			if (verbose && !reported95)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported95 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][95] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 51: // STATE 97 - _spin_nvr.tmp:51 - [(((state[0]==4)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported97 = 0;
			if (verbose && !reported97)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported97 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported97 = 0;
			if (verbose && !reported97)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported97 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][97] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 52: // STATE 99 - _spin_nvr.tmp:52 - [(((state[0]==4)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported99 = 0;
			if (verbose && !reported99)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported99 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported99 = 0;
			if (verbose && !reported99)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported99 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][99] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 53: // STATE 101 - _spin_nvr.tmp:53 - [(((state[0]==4)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported101 = 0;
			if (verbose && !reported101)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported101 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported101 = 0;
			if (verbose && !reported101)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported101 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][101] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 54: // STATE 103 - _spin_nvr.tmp:54 - [(((state[0]==4)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported103 = 0;
			if (verbose && !reported103)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported103 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported103 = 0;
			if (verbose && !reported103)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported103 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][103] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 55: // STATE 105 - _spin_nvr.tmp:55 - [(((state[0]==4)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported105 = 0;
			if (verbose && !reported105)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported105 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported105 = 0;
			if (verbose && !reported105)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported105 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][105] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 56: // STATE 107 - _spin_nvr.tmp:56 - [(((state[0]==4)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported107 = 0;
			if (verbose && !reported107)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported107 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported107 = 0;
			if (verbose && !reported107)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported107 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][107] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 57: // STATE 109 - _spin_nvr.tmp:57 - [(((state[0]==3)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported109 = 0;
			if (verbose && !reported109)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported109 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported109 = 0;
			if (verbose && !reported109)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported109 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][109] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 58: // STATE 111 - _spin_nvr.tmp:58 - [(((state[0]==3)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported111 = 0;
			if (verbose && !reported111)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported111 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported111 = 0;
			if (verbose && !reported111)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported111 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][111] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 59: // STATE 113 - _spin_nvr.tmp:59 - [(((state[0]==3)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported113 = 0;
			if (verbose && !reported113)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported113 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported113 = 0;
			if (verbose && !reported113)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported113 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][113] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 60: // STATE 115 - _spin_nvr.tmp:60 - [(((state[0]==3)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported115 = 0;
			if (verbose && !reported115)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported115 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported115 = 0;
			if (verbose && !reported115)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported115 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][115] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 61: // STATE 117 - _spin_nvr.tmp:61 - [(((state[0]==3)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported117 = 0;
			if (verbose && !reported117)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported117 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported117 = 0;
			if (verbose && !reported117)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported117 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][117] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 62: // STATE 119 - _spin_nvr.tmp:62 - [(((state[0]==3)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported119 = 0;
			if (verbose && !reported119)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported119 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported119 = 0;
			if (verbose && !reported119)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported119 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][119] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 63: // STATE 121 - _spin_nvr.tmp:63 - [(((state[0]==3)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported121 = 0;
			if (verbose && !reported121)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported121 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported121 = 0;
			if (verbose && !reported121)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported121 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][121] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 64: // STATE 123 - _spin_nvr.tmp:64 - [(((state[0]==3)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported123 = 0;
			if (verbose && !reported123)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported123 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported123 = 0;
			if (verbose && !reported123)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported123 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][123] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 65: // STATE 125 - _spin_nvr.tmp:65 - [(((state[0]==3)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported125 = 0;
			if (verbose && !reported125)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported125 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported125 = 0;
			if (verbose && !reported125)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported125 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][125] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 66: // STATE 127 - _spin_nvr.tmp:66 - [(((state[0]==2)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported127 = 0;
			if (verbose && !reported127)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported127 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported127 = 0;
			if (verbose && !reported127)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported127 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][127] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 67: // STATE 129 - _spin_nvr.tmp:67 - [(((state[0]==2)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported129 = 0;
			if (verbose && !reported129)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported129 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported129 = 0;
			if (verbose && !reported129)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported129 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][129] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 68: // STATE 131 - _spin_nvr.tmp:68 - [(((state[0]==2)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported131 = 0;
			if (verbose && !reported131)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported131 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported131 = 0;
			if (verbose && !reported131)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported131 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][131] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 69: // STATE 133 - _spin_nvr.tmp:69 - [(((state[0]==2)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported133 = 0;
			if (verbose && !reported133)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported133 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported133 = 0;
			if (verbose && !reported133)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported133 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][133] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 70: // STATE 135 - _spin_nvr.tmp:70 - [(((state[0]==2)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported135 = 0;
			if (verbose && !reported135)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported135 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported135 = 0;
			if (verbose && !reported135)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported135 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][135] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 71: // STATE 137 - _spin_nvr.tmp:71 - [(((state[0]==2)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported137 = 0;
			if (verbose && !reported137)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported137 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported137 = 0;
			if (verbose && !reported137)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported137 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][137] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 72: // STATE 139 - _spin_nvr.tmp:72 - [(((state[0]==2)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported139 = 0;
			if (verbose && !reported139)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported139 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported139 = 0;
			if (verbose && !reported139)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported139 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][139] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 73: // STATE 141 - _spin_nvr.tmp:73 - [(((state[0]==2)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported141 = 0;
			if (verbose && !reported141)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported141 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported141 = 0;
			if (verbose && !reported141)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported141 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][141] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 74: // STATE 143 - _spin_nvr.tmp:74 - [(((state[0]==2)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported143 = 0;
			if (verbose && !reported143)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported143 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported143 = 0;
			if (verbose && !reported143)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported143 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][143] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 75: // STATE 145 - _spin_nvr.tmp:75 - [(((state[0]==10)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported145 = 0;
			if (verbose && !reported145)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported145 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported145 = 0;
			if (verbose && !reported145)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported145 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][145] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 76: // STATE 147 - _spin_nvr.tmp:76 - [(((state[0]==10)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported147 = 0;
			if (verbose && !reported147)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported147 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported147 = 0;
			if (verbose && !reported147)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported147 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][147] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 77: // STATE 149 - _spin_nvr.tmp:77 - [(((state[0]==10)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported149 = 0;
			if (verbose && !reported149)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported149 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported149 = 0;
			if (verbose && !reported149)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported149 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][149] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 78: // STATE 151 - _spin_nvr.tmp:78 - [(((state[0]==10)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported151 = 0;
			if (verbose && !reported151)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported151 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported151 = 0;
			if (verbose && !reported151)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported151 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][151] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 79: // STATE 153 - _spin_nvr.tmp:79 - [(((state[0]==10)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported153 = 0;
			if (verbose && !reported153)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported153 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported153 = 0;
			if (verbose && !reported153)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported153 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][153] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 80: // STATE 155 - _spin_nvr.tmp:80 - [(((state[0]==10)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported155 = 0;
			if (verbose && !reported155)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported155 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported155 = 0;
			if (verbose && !reported155)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported155 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][155] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 81: // STATE 157 - _spin_nvr.tmp:81 - [(((state[0]==10)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported157 = 0;
			if (verbose && !reported157)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported157 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported157 = 0;
			if (verbose && !reported157)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported157 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][157] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 82: // STATE 159 - _spin_nvr.tmp:82 - [(((state[0]==10)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported159 = 0;
			if (verbose && !reported159)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported159 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported159 = 0;
			if (verbose && !reported159)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported159 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][159] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 83: // STATE 161 - _spin_nvr.tmp:83 - [(((state[0]==10)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported161 = 0;
			if (verbose && !reported161)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported161 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported161 = 0;
			if (verbose && !reported161)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported161 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][161] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 84: // STATE 168 - _spin_nvr.tmp:88 - [(((state[0]==9)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported168 = 0;
			if (verbose && !reported168)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported168 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported168 = 0;
			if (verbose && !reported168)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported168 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][168] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 85: // STATE 173 - _spin_nvr.tmp:92 - [(((state[0]==9)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported173 = 0;
			if (verbose && !reported173)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported173 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported173 = 0;
			if (verbose && !reported173)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported173 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][173] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 86: // STATE 178 - _spin_nvr.tmp:96 - [(((state[0]==9)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported178 = 0;
			if (verbose && !reported178)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported178 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported178 = 0;
			if (verbose && !reported178)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported178 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][178] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 87: // STATE 183 - _spin_nvr.tmp:100 - [(((state[0]==9)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported183 = 0;
			if (verbose && !reported183)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported183 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported183 = 0;
			if (verbose && !reported183)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported183 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][183] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 88: // STATE 188 - _spin_nvr.tmp:104 - [(((state[0]==9)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported188 = 0;
			if (verbose && !reported188)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported188 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported188 = 0;
			if (verbose && !reported188)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported188 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][188] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 89: // STATE 193 - _spin_nvr.tmp:108 - [(((state[0]==9)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported193 = 0;
			if (verbose && !reported193)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported193 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported193 = 0;
			if (verbose && !reported193)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported193 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][193] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 90: // STATE 198 - _spin_nvr.tmp:112 - [(((state[0]==9)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported198 = 0;
			if (verbose && !reported198)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported198 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported198 = 0;
			if (verbose && !reported198)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported198 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][198] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 91: // STATE 203 - _spin_nvr.tmp:116 - [(((state[0]==9)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported203 = 0;
			if (verbose && !reported203)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported203 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported203 = 0;
			if (verbose && !reported203)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported203 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][203] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 92: // STATE 208 - _spin_nvr.tmp:120 - [(((state[0]==9)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported208 = 0;
			if (verbose && !reported208)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported208 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported208 = 0;
			if (verbose && !reported208)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported208 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][208] = 1;
		if (!(((now.state[0]==9)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 93: // STATE 213 - _spin_nvr.tmp:124 - [(((state[0]==8)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported213 = 0;
			if (verbose && !reported213)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported213 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported213 = 0;
			if (verbose && !reported213)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported213 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][213] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 94: // STATE 218 - _spin_nvr.tmp:128 - [(((state[0]==8)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported218 = 0;
			if (verbose && !reported218)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported218 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported218 = 0;
			if (verbose && !reported218)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported218 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][218] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 95: // STATE 223 - _spin_nvr.tmp:132 - [(((state[0]==8)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported223 = 0;
			if (verbose && !reported223)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported223 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported223 = 0;
			if (verbose && !reported223)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported223 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][223] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 96: // STATE 228 - _spin_nvr.tmp:136 - [(((state[0]==8)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported228 = 0;
			if (verbose && !reported228)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported228 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported228 = 0;
			if (verbose && !reported228)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported228 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][228] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 97: // STATE 233 - _spin_nvr.tmp:140 - [(((state[0]==8)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported233 = 0;
			if (verbose && !reported233)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported233 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported233 = 0;
			if (verbose && !reported233)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported233 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][233] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 98: // STATE 238 - _spin_nvr.tmp:144 - [(((state[0]==8)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported238 = 0;
			if (verbose && !reported238)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported238 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported238 = 0;
			if (verbose && !reported238)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported238 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][238] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 99: // STATE 243 - _spin_nvr.tmp:148 - [(((state[0]==8)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported243 = 0;
			if (verbose && !reported243)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported243 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported243 = 0;
			if (verbose && !reported243)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported243 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][243] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 100: // STATE 248 - _spin_nvr.tmp:152 - [(((state[0]==8)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported248 = 0;
			if (verbose && !reported248)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported248 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported248 = 0;
			if (verbose && !reported248)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported248 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][248] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 101: // STATE 253 - _spin_nvr.tmp:156 - [(((state[0]==8)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported253 = 0;
			if (verbose && !reported253)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported253 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported253 = 0;
			if (verbose && !reported253)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported253 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][253] = 1;
		if (!(((now.state[0]==8)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 102: // STATE 258 - _spin_nvr.tmp:160 - [(((state[0]==7)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported258 = 0;
			if (verbose && !reported258)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported258 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported258 = 0;
			if (verbose && !reported258)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported258 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][258] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 103: // STATE 263 - _spin_nvr.tmp:164 - [(((state[0]==7)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported263 = 0;
			if (verbose && !reported263)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported263 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported263 = 0;
			if (verbose && !reported263)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported263 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][263] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 104: // STATE 268 - _spin_nvr.tmp:168 - [(((state[0]==7)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported268 = 0;
			if (verbose && !reported268)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported268 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported268 = 0;
			if (verbose && !reported268)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported268 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][268] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 105: // STATE 273 - _spin_nvr.tmp:172 - [(((state[0]==7)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported273 = 0;
			if (verbose && !reported273)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported273 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported273 = 0;
			if (verbose && !reported273)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported273 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][273] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 106: // STATE 278 - _spin_nvr.tmp:176 - [(((state[0]==7)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported278 = 0;
			if (verbose && !reported278)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported278 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported278 = 0;
			if (verbose && !reported278)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported278 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][278] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 107: // STATE 283 - _spin_nvr.tmp:180 - [(((state[0]==7)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported283 = 0;
			if (verbose && !reported283)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported283 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported283 = 0;
			if (verbose && !reported283)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported283 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][283] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 108: // STATE 288 - _spin_nvr.tmp:184 - [(((state[0]==7)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported288 = 0;
			if (verbose && !reported288)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported288 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported288 = 0;
			if (verbose && !reported288)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported288 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][288] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 109: // STATE 293 - _spin_nvr.tmp:188 - [(((state[0]==7)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported293 = 0;
			if (verbose && !reported293)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported293 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported293 = 0;
			if (verbose && !reported293)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported293 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][293] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 110: // STATE 298 - _spin_nvr.tmp:192 - [(((state[0]==7)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported298 = 0;
			if (verbose && !reported298)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported298 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported298 = 0;
			if (verbose && !reported298)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported298 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][298] = 1;
		if (!(((now.state[0]==7)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 111: // STATE 303 - _spin_nvr.tmp:196 - [(((state[0]==6)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported303 = 0;
			if (verbose && !reported303)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported303 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported303 = 0;
			if (verbose && !reported303)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported303 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][303] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 112: // STATE 308 - _spin_nvr.tmp:200 - [(((state[0]==6)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported308 = 0;
			if (verbose && !reported308)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported308 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported308 = 0;
			if (verbose && !reported308)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported308 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][308] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 113: // STATE 313 - _spin_nvr.tmp:204 - [(((state[0]==6)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported313 = 0;
			if (verbose && !reported313)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported313 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported313 = 0;
			if (verbose && !reported313)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported313 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][313] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 114: // STATE 318 - _spin_nvr.tmp:208 - [(((state[0]==6)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported318 = 0;
			if (verbose && !reported318)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported318 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported318 = 0;
			if (verbose && !reported318)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported318 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][318] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 115: // STATE 323 - _spin_nvr.tmp:212 - [(((state[0]==6)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported323 = 0;
			if (verbose && !reported323)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported323 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported323 = 0;
			if (verbose && !reported323)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported323 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][323] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 116: // STATE 328 - _spin_nvr.tmp:216 - [(((state[0]==6)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported328 = 0;
			if (verbose && !reported328)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported328 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported328 = 0;
			if (verbose && !reported328)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported328 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][328] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 117: // STATE 333 - _spin_nvr.tmp:220 - [(((state[0]==6)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported333 = 0;
			if (verbose && !reported333)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported333 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported333 = 0;
			if (verbose && !reported333)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported333 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][333] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 118: // STATE 338 - _spin_nvr.tmp:224 - [(((state[0]==6)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported338 = 0;
			if (verbose && !reported338)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported338 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported338 = 0;
			if (verbose && !reported338)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported338 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][338] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 119: // STATE 343 - _spin_nvr.tmp:228 - [(((state[0]==6)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported343 = 0;
			if (verbose && !reported343)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported343 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported343 = 0;
			if (verbose && !reported343)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported343 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][343] = 1;
		if (!(((now.state[0]==6)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 120: // STATE 348 - _spin_nvr.tmp:232 - [(((state[0]==5)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported348 = 0;
			if (verbose && !reported348)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported348 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported348 = 0;
			if (verbose && !reported348)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported348 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][348] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 121: // STATE 353 - _spin_nvr.tmp:236 - [(((state[0]==5)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported353 = 0;
			if (verbose && !reported353)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported353 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported353 = 0;
			if (verbose && !reported353)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported353 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][353] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 122: // STATE 358 - _spin_nvr.tmp:240 - [(((state[0]==5)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported358 = 0;
			if (verbose && !reported358)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported358 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported358 = 0;
			if (verbose && !reported358)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported358 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][358] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 123: // STATE 363 - _spin_nvr.tmp:244 - [(((state[0]==5)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported363 = 0;
			if (verbose && !reported363)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported363 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported363 = 0;
			if (verbose && !reported363)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported363 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][363] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 124: // STATE 368 - _spin_nvr.tmp:248 - [(((state[0]==5)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported368 = 0;
			if (verbose && !reported368)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported368 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported368 = 0;
			if (verbose && !reported368)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported368 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][368] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 125: // STATE 373 - _spin_nvr.tmp:252 - [(((state[0]==5)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported373 = 0;
			if (verbose && !reported373)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported373 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported373 = 0;
			if (verbose && !reported373)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported373 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][373] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 126: // STATE 378 - _spin_nvr.tmp:256 - [(((state[0]==5)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported378 = 0;
			if (verbose && !reported378)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported378 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported378 = 0;
			if (verbose && !reported378)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported378 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][378] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 127: // STATE 383 - _spin_nvr.tmp:260 - [(((state[0]==5)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported383 = 0;
			if (verbose && !reported383)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported383 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported383 = 0;
			if (verbose && !reported383)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported383 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][383] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 128: // STATE 388 - _spin_nvr.tmp:264 - [(((state[0]==5)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported388 = 0;
			if (verbose && !reported388)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported388 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported388 = 0;
			if (verbose && !reported388)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported388 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][388] = 1;
		if (!(((now.state[0]==5)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 129: // STATE 393 - _spin_nvr.tmp:268 - [(((state[0]==4)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported393 = 0;
			if (verbose && !reported393)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported393 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported393 = 0;
			if (verbose && !reported393)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported393 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][393] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 130: // STATE 398 - _spin_nvr.tmp:272 - [(((state[0]==4)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported398 = 0;
			if (verbose && !reported398)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported398 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported398 = 0;
			if (verbose && !reported398)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported398 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][398] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 131: // STATE 403 - _spin_nvr.tmp:276 - [(((state[0]==4)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported403 = 0;
			if (verbose && !reported403)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported403 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported403 = 0;
			if (verbose && !reported403)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported403 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][403] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 132: // STATE 408 - _spin_nvr.tmp:280 - [(((state[0]==4)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported408 = 0;
			if (verbose && !reported408)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported408 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported408 = 0;
			if (verbose && !reported408)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported408 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][408] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 133: // STATE 413 - _spin_nvr.tmp:284 - [(((state[0]==4)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported413 = 0;
			if (verbose && !reported413)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported413 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported413 = 0;
			if (verbose && !reported413)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported413 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][413] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 134: // STATE 418 - _spin_nvr.tmp:288 - [(((state[0]==4)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported418 = 0;
			if (verbose && !reported418)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported418 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported418 = 0;
			if (verbose && !reported418)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported418 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][418] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 135: // STATE 423 - _spin_nvr.tmp:292 - [(((state[0]==4)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported423 = 0;
			if (verbose && !reported423)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported423 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported423 = 0;
			if (verbose && !reported423)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported423 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][423] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 136: // STATE 428 - _spin_nvr.tmp:296 - [(((state[0]==4)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported428 = 0;
			if (verbose && !reported428)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported428 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported428 = 0;
			if (verbose && !reported428)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported428 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][428] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 137: // STATE 433 - _spin_nvr.tmp:300 - [(((state[0]==4)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported433 = 0;
			if (verbose && !reported433)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported433 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported433 = 0;
			if (verbose && !reported433)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported433 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][433] = 1;
		if (!(((now.state[0]==4)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 138: // STATE 438 - _spin_nvr.tmp:304 - [(((state[0]==3)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported438 = 0;
			if (verbose && !reported438)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported438 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported438 = 0;
			if (verbose && !reported438)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported438 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][438] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 139: // STATE 443 - _spin_nvr.tmp:308 - [(((state[0]==3)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported443 = 0;
			if (verbose && !reported443)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported443 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported443 = 0;
			if (verbose && !reported443)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported443 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][443] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 140: // STATE 448 - _spin_nvr.tmp:312 - [(((state[0]==3)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported448 = 0;
			if (verbose && !reported448)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported448 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported448 = 0;
			if (verbose && !reported448)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported448 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][448] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 141: // STATE 453 - _spin_nvr.tmp:316 - [(((state[0]==3)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported453 = 0;
			if (verbose && !reported453)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported453 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported453 = 0;
			if (verbose && !reported453)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported453 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][453] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 142: // STATE 458 - _spin_nvr.tmp:320 - [(((state[0]==3)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported458 = 0;
			if (verbose && !reported458)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported458 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported458 = 0;
			if (verbose && !reported458)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported458 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][458] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 143: // STATE 463 - _spin_nvr.tmp:324 - [(((state[0]==3)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported463 = 0;
			if (verbose && !reported463)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported463 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported463 = 0;
			if (verbose && !reported463)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported463 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][463] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 144: // STATE 468 - _spin_nvr.tmp:328 - [(((state[0]==3)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported468 = 0;
			if (verbose && !reported468)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported468 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported468 = 0;
			if (verbose && !reported468)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported468 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][468] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 145: // STATE 473 - _spin_nvr.tmp:332 - [(((state[0]==3)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported473 = 0;
			if (verbose && !reported473)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported473 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported473 = 0;
			if (verbose && !reported473)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported473 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][473] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 146: // STATE 478 - _spin_nvr.tmp:336 - [(((state[0]==3)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported478 = 0;
			if (verbose && !reported478)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported478 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported478 = 0;
			if (verbose && !reported478)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported478 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][478] = 1;
		if (!(((now.state[0]==3)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 147: // STATE 483 - _spin_nvr.tmp:340 - [(((state[0]==2)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported483 = 0;
			if (verbose && !reported483)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported483 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported483 = 0;
			if (verbose && !reported483)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported483 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][483] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 148: // STATE 488 - _spin_nvr.tmp:344 - [(((state[0]==2)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported488 = 0;
			if (verbose && !reported488)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported488 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported488 = 0;
			if (verbose && !reported488)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported488 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][488] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 149: // STATE 493 - _spin_nvr.tmp:348 - [(((state[0]==2)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported493 = 0;
			if (verbose && !reported493)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported493 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported493 = 0;
			if (verbose && !reported493)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported493 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][493] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 150: // STATE 498 - _spin_nvr.tmp:352 - [(((state[0]==2)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported498 = 0;
			if (verbose && !reported498)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported498 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported498 = 0;
			if (verbose && !reported498)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported498 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][498] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 151: // STATE 503 - _spin_nvr.tmp:356 - [(((state[0]==2)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported503 = 0;
			if (verbose && !reported503)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported503 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported503 = 0;
			if (verbose && !reported503)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported503 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][503] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 152: // STATE 508 - _spin_nvr.tmp:360 - [(((state[0]==2)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported508 = 0;
			if (verbose && !reported508)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported508 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported508 = 0;
			if (verbose && !reported508)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported508 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][508] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 153: // STATE 513 - _spin_nvr.tmp:364 - [(((state[0]==2)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported513 = 0;
			if (verbose && !reported513)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported513 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported513 = 0;
			if (verbose && !reported513)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported513 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][513] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 154: // STATE 518 - _spin_nvr.tmp:368 - [(((state[0]==2)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported518 = 0;
			if (verbose && !reported518)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported518 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported518 = 0;
			if (verbose && !reported518)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported518 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][518] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 155: // STATE 523 - _spin_nvr.tmp:372 - [(((state[0]==2)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported523 = 0;
			if (verbose && !reported523)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported523 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported523 = 0;
			if (verbose && !reported523)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported523 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][523] = 1;
		if (!(((now.state[0]==2)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 156: // STATE 528 - _spin_nvr.tmp:376 - [(((state[0]==10)&&(state[1]==9)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported528 = 0;
			if (verbose && !reported528)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported528 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported528 = 0;
			if (verbose && !reported528)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported528 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][528] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==9))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 157: // STATE 533 - _spin_nvr.tmp:380 - [(((state[0]==10)&&(state[1]==8)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported533 = 0;
			if (verbose && !reported533)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported533 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported533 = 0;
			if (verbose && !reported533)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported533 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][533] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==8))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 158: // STATE 538 - _spin_nvr.tmp:384 - [(((state[0]==10)&&(state[1]==7)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported538 = 0;
			if (verbose && !reported538)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported538 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported538 = 0;
			if (verbose && !reported538)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported538 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][538] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==7))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 159: // STATE 543 - _spin_nvr.tmp:388 - [(((state[0]==10)&&(state[1]==6)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported543 = 0;
			if (verbose && !reported543)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported543 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported543 = 0;
			if (verbose && !reported543)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported543 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][543] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==6))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 160: // STATE 548 - _spin_nvr.tmp:392 - [(((state[0]==10)&&(state[1]==5)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported548 = 0;
			if (verbose && !reported548)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported548 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported548 = 0;
			if (verbose && !reported548)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported548 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][548] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==5))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 161: // STATE 553 - _spin_nvr.tmp:396 - [(((state[0]==10)&&(state[1]==4)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported553 = 0;
			if (verbose && !reported553)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported553 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported553 = 0;
			if (verbose && !reported553)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported553 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][553] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==4))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 162: // STATE 558 - _spin_nvr.tmp:400 - [(((state[0]==10)&&(state[1]==3)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported558 = 0;
			if (verbose && !reported558)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported558 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported558 = 0;
			if (verbose && !reported558)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported558 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][558] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==3))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 163: // STATE 563 - _spin_nvr.tmp:404 - [(((state[0]==10)&&(state[1]==2)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported563 = 0;
			if (verbose && !reported563)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported563 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported563 = 0;
			if (verbose && !reported563)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported563 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][563] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==2))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 164: // STATE 568 - _spin_nvr.tmp:408 - [(((state[0]==10)&&(state[1]==10)))] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported568 = 0;
			if (verbose && !reported568)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported568 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported568 = 0;
			if (verbose && !reported568)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported568 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][568] = 1;
		if (!(((now.state[0]==10)&&(now.state[1]==10))))
			continue;
		_m = 3; goto P999; /* 0 */
	case 165: // STATE 573 - _spin_nvr.tmp:410 - [-end-] (0:0:0 - 1)
		
#if defined(VERI) && !defined(NP)
#if NCLAIMS>1
		{	static int reported573 = 0;
			if (verbose && !reported573)
			{	int nn = (int) ((Pclaim *)pptr(0))->_n;
				printf("depth %ld: Claim %s (%d), state %d (line %d)\n",
					depth, procname[spin_c_typ[nn]], nn, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported573 = 1;
				fflush(stdout);
		}	}
#else
		{	static int reported573 = 0;
			if (verbose && !reported573)
			{	printf("depth %d: Claim, state %d (line %d)\n",
					(int) depth, (int) ((Pclaim *)pptr(0))->_p, src_claim[ (int) ((Pclaim *)pptr(0))->_p ]);
				reported573 = 1;
				fflush(stdout);
		}	}
#endif
#endif
		reached[3][573] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC :init: */
	case 166: // STATE 1 - m.pml:120 - [state[0] = 0] (0:3:2 - 1)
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
	case 167: // STATE 3 - m.pml:122 - [(run TCP(AtoN,NtoA,0))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][3] = 1;
		if (!(addproc(II, 1, 1, now.AtoN, now.NtoA, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 168: // STATE 4 - m.pml:123 - [(run TCP(BtoN,NtoB,1))] (0:0:0 - 1)
		IfNotBlocked
		reached[2][4] = 1;
		if (!(addproc(II, 1, 1, now.BtoN, now.NtoB, 1)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 169: // STATE 5 - m.pml:124 - [(run Network())] (0:0:0 - 1)
		IfNotBlocked
		reached[2][5] = 1;
		if (!(addproc(II, 1, 0, 0, 0, 0)))
			continue;
		_m = 3; goto P999; /* 0 */
	case 170: // STATE 7 - m.pml:127 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[2][7] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC TCP */
	case 171: // STATE 1 - m.pml:47 - [state[i] = 0] (0:0:1 - 1)
		IfNotBlocked
		reached[1][1] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 0;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 172: // STATE 3 - m.pml:52 - [snd!SYN] (0:0:0 - 1)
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
	case 173: // STATE 7 - m.pml:57 - [state[i] = 1] (0:0:1 - 2)
		IfNotBlocked
		reached[1][7] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 1;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 174: // STATE 8 - m.pml:59 - [rcv?SYN] (0:0:0 - 1)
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
	case 175: // STATE 9 - m.pml:59 - [snd!SYN] (0:0:0 - 1)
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
	case 176: // STATE 10 - m.pml:60 - [snd!ACK] (0:0:0 - 1)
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
	case 177: // STATE 12 - m.pml:62 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][12] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 178: // STATE 16 - m.pml:66 - [state[i] = 2] (0:0:1 - 3)
		IfNotBlocked
		reached[1][16] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 2;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 179: // STATE 17 - m.pml:68 - [rcv?SYN] (0:0:0 - 1)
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
	case 180: // STATE 18 - m.pml:71 - [rcv?ACK] (0:0:0 - 1)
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
	case 181: // STATE 19 - m.pml:71 - [snd!ACK] (0:0:0 - 1)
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
	case 182: // STATE 21 - m.pml:73 - [snd!ACK] (0:0:0 - 1)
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
	case 183: // STATE 25 - m.pml:75 - [rcv?ACK] (0:0:0 - 1)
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
	case 184: // STATE 26 - m.pml:75 - [rcv?SYN] (0:0:0 - 1)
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
	case 185: // STATE 27 - m.pml:75 - [snd!ACK] (0:0:0 - 1)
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
	case 186: // STATE 29 - m.pml:77 - [(timeout)] (0:0:0 - 1)
		IfNotBlocked
		reached[1][29] = 1;
		if (!(((trpt->tau)&1)))
			continue;
		_m = 1; goto P999; /* 0 */
	case 187: // STATE 33 - m.pml:80 - [state[i] = 3] (0:0:1 - 6)
		IfNotBlocked
		reached[1][33] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 3;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 188: // STATE 34 - m.pml:81 - [rcv?ACK] (0:0:0 - 1)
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
	case 189: // STATE 36 - m.pml:84 - [state[i] = 4] (0:0:1 - 6)
		IfNotBlocked
		reached[1][36] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 4;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 190: // STATE 37 - m.pml:87 - [snd!FIN] (0:0:0 - 1)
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
	case 191: // STATE 39 - m.pml:89 - [rcv?FIN] (0:0:0 - 1)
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
	case 192: // STATE 40 - m.pml:89 - [snd!ACK] (0:0:0 - 1)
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
	case 193: // STATE 44 - m.pml:92 - [state[i] = 5] (0:0:1 - 3)
		IfNotBlocked
		reached[1][44] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 5;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 194: // STATE 45 - m.pml:95 - [rcv?FIN] (0:0:0 - 1)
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
	case 195: // STATE 46 - m.pml:95 - [snd!ACK] (0:0:0 - 1)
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
	case 196: // STATE 48 - m.pml:97 - [rcv?ACK] (0:0:0 - 1)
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
	case 197: // STATE 52 - m.pml:100 - [state[i] = 6] (0:0:1 - 3)
		IfNotBlocked
		reached[1][52] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 6;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 198: // STATE 53 - m.pml:101 - [snd!FIN] (0:0:0 - 1)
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
	case 199: // STATE 55 - m.pml:103 - [state[i] = 7] (0:0:1 - 2)
		IfNotBlocked
		reached[1][55] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 7;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 200: // STATE 56 - m.pml:104 - [rcv?FIN] (0:0:0 - 1)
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
	case 201: // STATE 57 - m.pml:104 - [snd!ACK] (0:0:0 - 1)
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
	case 202: // STATE 59 - m.pml:106 - [state[i] = 8] (0:0:1 - 2)
		IfNotBlocked
		reached[1][59] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 8;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 203: // STATE 60 - m.pml:107 - [rcv?ACK] (0:0:0 - 1)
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
	case 204: // STATE 62 - m.pml:109 - [state[i] = 9] (0:0:1 - 2)
		IfNotBlocked
		reached[1][62] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 9;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 205: // STATE 63 - m.pml:110 - [rcv?ACK] (0:0:0 - 1)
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
	case 206: // STATE 65 - m.pml:112 - [state[i] = 10] (0:0:1 - 4)
		IfNotBlocked
		reached[1][65] = 1;
		(trpt+1)->bup.oval = now.state[ Index(((P1 *)_this)->i, 2) ];
		now.state[ Index(((P1 *)_this)->i, 2) ] = 10;
#ifdef VAR_RANGES
		logval("state[TCP:i]", now.state[ Index(((P1 *)_this)->i, 2) ]);
#endif
		;
		_m = 3; goto P999; /* 0 */
	case 207: // STATE 68 - m.pml:116 - [-end-] (0:0:0 - 1)
		IfNotBlocked
		reached[1][68] = 1;
		if (!delproc(1, II)) continue;
		_m = 3; goto P999; /* 0 */

		 /* PROC Network */
	case 208: // STATE 1 - m.pml:33 - [AtoN?msg] (0:0:1 - 1)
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
	case 209: // STATE 2 - m.pml:35 - [NtoB!msg] (0:0:0 - 1)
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
	case 210: // STATE 5 - m.pml:37 - [BtoN?msg] (0:0:1 - 1)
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
	case 211: // STATE 6 - m.pml:39 - [NtoA!msg] (0:0:0 - 1)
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
	case 212: // STATE 12 - m.pml:42 - [-end-] (0:0:0 - 1)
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

