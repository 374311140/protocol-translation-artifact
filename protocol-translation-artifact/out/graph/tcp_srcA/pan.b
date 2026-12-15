	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* PROC :init: */

	case 3: // STATE 1
		;
		now.state[0] = trpt->bup.oval;
		;
		goto R999;

	case 4: // STATE 2
		;
		now.state[1] = trpt->bup.oval;
		;
		goto R999;

	case 5: // STATE 3
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 6: // STATE 4
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 7: // STATE 5
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 8: // STATE 7
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC TCP */

	case 9: // STATE 1
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 10: // STATE 3
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 11: // STATE 7
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 12: // STATE 8
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 13: // STATE 9
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 14: // STATE 10
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 16: // STATE 16
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 17: // STATE 17
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 18: // STATE 18
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 19: // STATE 19
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 20: // STATE 21
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 21: // STATE 25
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 22: // STATE 26
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 23: // STATE 27
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 25: // STATE 33
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 26: // STATE 34
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 27: // STATE 36
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 28: // STATE 37
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 29: // STATE 39
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 30: // STATE 40
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 31: // STATE 44
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 32: // STATE 45
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 33: // STATE 46
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 34: // STATE 48
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 35: // STATE 52
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 36: // STATE 53
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 37: // STATE 55
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 38: // STATE 56
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 39: // STATE 57
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 40: // STATE 59
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 41: // STATE 60
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 42: // STATE 62
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 43: // STATE 63
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 44: // STATE 65
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 45: // STATE 67
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 46: // STATE 68
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Network */

	case 47: // STATE 1
		;
		XX = 1;
		unrecv(now.AtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 48: // STATE 2
		;
		_m = unsend(now.NtoB);
		;
		goto R999;

	case 49: // STATE 5
		;
		XX = 1;
		unrecv(now.BtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 50: // STATE 6
		;
		_m = unsend(now.NtoA);
		;
		goto R999;

	case 51: // STATE 12
		;
		p_restor(II);
		;
		;
		goto R999;
	}

