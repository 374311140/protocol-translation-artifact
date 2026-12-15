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

		 /* PROC IRP_1 */

	case 9: // STATE 3
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 10: // STATE 5
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 11: // STATE 7
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 12: // STATE 9
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 13: // STATE 11
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 14: // STATE 13
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 15: // STATE 15
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 16: // STATE 17
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 17: // STATE 19
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 18: // STATE 21
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 19: // STATE 23
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 20: // STATE 25
		;
		now.state[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 21: // STATE 27
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 22: // STATE 29
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 23: // STATE 36
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 24: // STATE 40
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 7, 1);
		;
		;
		goto R999;
;
		;
		
	case 26: // STATE 46
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 27: // STATE 48
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;
;
		;
		
	case 29: // STATE 54
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 30: // STATE 56
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 31: // STATE 60
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 32: // STATE 62
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 33: // STATE 66
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 34: // STATE 68
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 35: // STATE 70
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 36: // STATE 72
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 37: // STATE 74
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 38: // STATE 76
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 39: // STATE 78
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 40: // STATE 80
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 41: // STATE 82
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 42: // STATE 84
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 43: // STATE 86
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 44: // STATE 88
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 45: // STATE 90
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 46: // STATE 93
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC IRP_0 */

	case 47: // STATE 1
		;
		XX = 1;
		unrecv(((P0 *)_this)->ir_chan_0, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 48: // STATE 3
		;
		XX = 1;
		unrecv(((P0 *)_this)->ir_chan_2, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 49: // STATE 7
		;
		_m = unsend(((P0 *)_this)->ir_chan_1);
		;
		goto R999;

	case 50: // STATE 9
		;
		_m = unsend(((P0 *)_this)->ir_chan_3);
		;
		goto R999;

	case 51: // STATE 12
		;
		p_restor(II);
		;
		;
		goto R999;
	}

