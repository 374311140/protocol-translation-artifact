	switch (t->back) {
	default: Uerror("bad return move");
	case  0: goto R999; /* nothing to undo */

		 /* PROC :init: */

	case 3: // STATE 1
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 4: // STATE 2
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 5: // STATE 3
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 6: // STATE 5
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC IRP_1 */

	case 7: // STATE 3
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 8: // STATE 5
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 10, 1);
		;
		;
		goto R999;
;
		;
		
	case 10: // STATE 11
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 11: // STATE 13
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 12: // STATE 15
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 13: // STATE 17
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 14: // STATE 19
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;
;
		;
		
	case 16: // STATE 22
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 17: // STATE 24
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 18: // STATE 26
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 19: // STATE 31
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 20: // STATE 32
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 21: // STATE 33
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 22: // STATE 34
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 23: // STATE 35
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 6, 1);
		;
		;
		goto R999;
;
		;
		
	case 25: // STATE 38
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 4, 1);
		;
		;
		goto R999;
;
		;
		
	case 27: // STATE 42
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 28: // STATE 49
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 29: // STATE 51
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 3, 1);
		;
		;
		goto R999;
;
		;
		
	case 31: // STATE 57
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 3, 1);
		;
		;
		goto R999;
;
		;
		
	case 33: // STATE 65
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 34: // STATE 75
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 35: // STATE 79
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 36: // STATE 81
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 37: // STATE 83
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 2, 1);
		;
		;
		goto R999;
;
		;
		
	case 39: // STATE 89
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 40: // STATE 91
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_1, XX-1, 0, 6, 1);
		;
		;
		goto R999;
;
		;
		
	case 42: // STATE 95
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 43: // STATE 99
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 44: // STATE 101
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 45: // STATE 103
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 46: // STATE 105
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 47: // STATE 107
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 48: // STATE 109
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 49: // STATE 111
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 50: // STATE 113
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 51: // STATE 115
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 52: // STATE 117
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 53: // STATE 119
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 54: // STATE 121
		;
		_m = unsend(((P1 *)_this)->ir_chan_0);
		;
		goto R999;

	case 55: // STATE 124
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC IRP_0 */

	case 56: // STATE 1
		;
		XX = 1;
		unrecv(((P0 *)_this)->ir_chan_0, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 57: // STATE 3
		;
		XX = 1;
		unrecv(((P0 *)_this)->ir_chan_2, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 58: // STATE 7
		;
		_m = unsend(((P0 *)_this)->ir_chan_1);
		;
		goto R999;

	case 59: // STATE 9
		;
		_m = unsend(((P0 *)_this)->ir_chan_3);
		;
		goto R999;

	case 60: // STATE 12
		;
		p_restor(II);
		;
		;
		goto R999;
	}

