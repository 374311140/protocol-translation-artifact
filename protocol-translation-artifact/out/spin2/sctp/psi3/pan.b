	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* CLAIM psi3 */
;
		;
		;
		
	case 4: // STATE 3
		goto R999;
;
		;
		;
		;
		;
		;
		;
		
	case 8: // STATE 17
		goto R999;
;
		
	case 9: // STATE 23
		goto R999;
;
		;
		;
		
	case 11: // STATE 33
		goto R999;
;
		;
		;
		;
		;
		
	case 14: // STATE 43
		goto R999;

	case 15: // STATE 52
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC :init: */

	case 16: // STATE 1
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 17: // STATE 2
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 18: // STATE 3
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 19: // STATE 4
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 20: // STATE 6
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC SCTP */

	case 21: // STATE 1
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 22: // STATE 3
		;
		((P2 *)_this)->data_sent = trpt->bup.ovals[1];
		((P2 *)_this)->outstanding = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;

	case 23: // STATE 4
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 24: // STATE 6
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 25: // STATE 7
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;
;
		;
		;
		;
		
	case 28: // STATE 13
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 29: // STATE 17
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 30: // STATE 18
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 31: // STATE 19
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 32: // STATE 21
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 33: // STATE 22
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 34: // STATE 24
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 35: // STATE 26
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 36: // STATE 27
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 37: // STATE 31
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 38: // STATE 32
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 39: // STATE 33
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 40: // STATE 35
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 41: // STATE 36
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 42: // STATE 38
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 43: // STATE 40
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 44: // STATE 44
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 45: // STATE 45
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 46: // STATE 47
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 47: // STATE 48
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 48: // STATE 50
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 49: // STATE 52
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 50: // STATE 54
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 51: // STATE 58
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 52: // STATE 59
		;
	/* 0 */	((P2 *)_this)->data_sent = trpt->bup.oval;
		;
		;
		goto R999;

	case 53: // STATE 60
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 54: // STATE 62
		;
		((P2 *)_this)->data_sent = trpt->bup.ovals[1];
		((P2 *)_this)->outstanding = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;

	case 55: // STATE 63
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 56: // STATE 64
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 57: // STATE 65
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 58: // STATE 66
		;
		((P2 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;
;
		;
		
	case 60: // STATE 70
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 61: // STATE 75
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 62: // STATE 76
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 63: // STATE 77
		;
		((P2 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;

	case 64: // STATE 79
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 65: // STATE 80
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 66: // STATE 82
		;
	/* 0 */	((P2 *)_this)->outstanding = trpt->bup.oval;
		;
		;
		goto R999;

	case 67: // STATE 83
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 68: // STATE 87
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 69: // STATE 88
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 70: // STATE 89
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 71: // STATE 91
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 72: // STATE 92
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 73: // STATE 94
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 74: // STATE 95
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 75: // STATE 97
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 76: // STATE 101
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 77: // STATE 102
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 78: // STATE 103
		;
		((P2 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;

	case 79: // STATE 105
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 80: // STATE 106
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 81: // STATE 108
		;
	/* 0 */	((P2 *)_this)->outstanding = trpt->bup.oval;
		;
		;
		goto R999;

	case 82: // STATE 109
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 83: // STATE 113
		;
		now.st[ Index(((P2 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 84: // STATE 114
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 85: // STATE 116
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 86: // STATE 117
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 87: // STATE 119
		;
		XX = 1;
		unrecv(((P2 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 88: // STATE 120
		;
		_m = unsend(((P2 *)_this)->snd);
		;
		goto R999;

	case 89: // STATE 124
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC NetworkBA */

	case 90: // STATE 1
		;
		XX = 1;
		unrecv(now.BtoN, XX-1, 0, ((P1 *)_this)->msg, 1);
		((P1 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 91: // STATE 2
		;
		_m = unsend(now.NtoA);
		;
		goto R999;

	case 92: // STATE 6
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC NetworkAB */

	case 93: // STATE 1
		;
		XX = 1;
		unrecv(now.AtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 94: // STATE 2
		;
		_m = unsend(now.NtoB);
		;
		goto R999;

	case 95: // STATE 6
		;
		p_restor(II);
		;
		;
		goto R999;
	}

