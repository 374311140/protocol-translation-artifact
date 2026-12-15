	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* CLAIM theta2 */
;
		
	case 3: // STATE 1
		goto R999;

	case 4: // STATE 10
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC :init: */

	case 5: // STATE 1
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 6: // STATE 2
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 7: // STATE 3
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 8: // STATE 5
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC DCCP */

	case 9: // STATE 1
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 10: // STATE 3
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 11: // STATE 7
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 12: // STATE 8
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 14: // STATE 14
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 15: // STATE 15
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 16: // STATE 16
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 17: // STATE 18
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 18: // STATE 20
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 19: // STATE 21
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 21: // STATE 27
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 22: // STATE 28
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 23: // STATE 30
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;
;
		;
		
	case 25: // STATE 33
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 26: // STATE 38
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 27: // STATE 42
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 28: // STATE 43
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 29: // STATE 45
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 30: // STATE 46
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 31: // STATE 48
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 33: // STATE 51
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 34: // STATE 52
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 35: // STATE 54
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 36: // STATE 55
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 37: // STATE 57
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 38: // STATE 62
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 39: // STATE 63
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 40: // STATE 64
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 41: // STATE 65
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 42: // STATE 66
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 43: // STATE 67
		;
	/* 0 */	((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		;
		goto R999;

	case 44: // STATE 68
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 45: // STATE 70
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 46: // STATE 71
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 47: // STATE 73
		;
	/* 0 */	((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		;
		goto R999;

	case 48: // STATE 74
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 49: // STATE 76
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 50: // STATE 77
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 51: // STATE 83
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 52: // STATE 84
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 53: // STATE 86
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;
;
		;
		
	case 55: // STATE 92
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;
;
		;
		
		 /* PROC Network */

	case 57: // STATE 1
		;
		XX = 1;
		unrecv(now.AtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 58: // STATE 2
		;
		_m = unsend(now.NtoB);
		;
		goto R999;

	case 59: // STATE 5
		;
		XX = 1;
		unrecv(now.BtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 60: // STATE 6
		;
		_m = unsend(now.NtoA);
		;
		goto R999;

	case 61: // STATE 12
		;
		p_restor(II);
		;
		;
		goto R999;
	}

