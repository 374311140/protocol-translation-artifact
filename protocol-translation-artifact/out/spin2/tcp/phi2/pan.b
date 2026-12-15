	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* CLAIM phi2 */
;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		;
		
	case 165: // STATE 573
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC :init: */

	case 166: // STATE 2
		;
		now.state[1] = trpt->bup.ovals[1];
		now.state[0] = trpt->bup.ovals[0];
		;
		ungrab_ints(trpt->bup.ovals, 2);
		goto R999;

	case 167: // STATE 3
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 168: // STATE 4
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 169: // STATE 5
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 170: // STATE 7
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC TCP */

	case 171: // STATE 1
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 172: // STATE 3
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 173: // STATE 7
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 174: // STATE 8
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 175: // STATE 9
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 176: // STATE 10
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 178: // STATE 16
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 179: // STATE 17
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 180: // STATE 18
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 181: // STATE 19
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 182: // STATE 21
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 183: // STATE 25
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 184: // STATE 26
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 185: // STATE 27
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 187: // STATE 33
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 188: // STATE 34
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 189: // STATE 36
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 190: // STATE 37
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 191: // STATE 39
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 192: // STATE 40
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 193: // STATE 44
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 194: // STATE 45
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 195: // STATE 46
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 196: // STATE 48
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 197: // STATE 52
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 198: // STATE 53
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 199: // STATE 55
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 200: // STATE 56
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 201: // STATE 57
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 202: // STATE 59
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 203: // STATE 60
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 204: // STATE 62
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 205: // STATE 63
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 206: // STATE 65
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 207: // STATE 68
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC Network */

	case 208: // STATE 1
		;
		XX = 1;
		unrecv(now.AtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 209: // STATE 2
		;
		_m = unsend(now.NtoB);
		;
		goto R999;

	case 210: // STATE 5
		;
		XX = 1;
		unrecv(now.BtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 211: // STATE 6
		;
		_m = unsend(now.NtoA);
		;
		goto R999;

	case 212: // STATE 12
		;
		p_restor(II);
		;
		;
		goto R999;
	}

