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

	case 6: // STATE 4
		;
		;
		delproc(0, now._nr_pr-1);
		;
		goto R999;

	case 7: // STATE 6
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC IRP_1 */

	case 8: // STATE 3
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 9: // STATE 5
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 10: // STATE 7
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 11: // STATE 9
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 12: // STATE 11
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 13: // STATE 13
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 14: // STATE 15
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 15: // STATE 17
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 16: // STATE 19
		;
		now.st[ Index(((P1 *)_this)->i, 2) ] = trpt->bup.oval;
		;
		goto R999;

	case 17: // STATE 21
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 18: // STATE 23
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 2, 1);
		;
		;
		goto R999;
;
		;
		;
		;
		
	case 21: // STATE 33
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 22: // STATE 35
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 23: // STATE 37
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 24: // STATE 39
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 25: // STATE 43
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 26: // STATE 45
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 27: // STATE 47
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 28: // STATE 49
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 29: // STATE 53
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 30: // STATE 55
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 31: // STATE 57
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 32: // STATE 59
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 33: // STATE 61
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 2, 1);
		;
		;
		goto R999;
;
		;
		
	case 35: // STATE 67
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 36: // STATE 69
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 4, 1);
		;
		;
		goto R999;
;
		;
		
	case 38: // STATE 75
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 39: // STATE 80
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 40: // STATE 82
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 5, 1);
		;
		;
		goto R999;
;
		;
		
	case 42: // STATE 88
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 43: // STATE 90
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 44: // STATE 92
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 45: // STATE 94
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 46: // STATE 98
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 47: // STATE 100
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 5, 1);
		;
		;
		goto R999;
;
		;
		
	case 49: // STATE 106
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 50: // STATE 108
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 51: // STATE 110
		;
		XX = 1;
		unrecv(((P1 *)_this)->ir_chan_0, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 52: // STATE 114
		;
		((P1 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;

	case 53: // STATE 116
		;
		((P1 *)_this)->data_sent = trpt->bup.oval;
		;
		goto R999;

	case 54: // STATE 118
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 55: // STATE 120
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 56: // STATE 122
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 57: // STATE 124
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 58: // STATE 126
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 59: // STATE 128
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 60: // STATE 130
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 61: // STATE 132
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 62: // STATE 134
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 63: // STATE 136
		;
		((P1 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;

	case 64: // STATE 138
		;
		((P1 *)_this)->data_sent = trpt->bup.oval;
		;
		goto R999;

	case 65: // STATE 140
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 66: // STATE 142
		;
		((P1 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;

	case 67: // STATE 144
		;
		((P1 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;

	case 68: // STATE 146
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 69: // STATE 148
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 70: // STATE 150
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 71: // STATE 152
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 72: // STATE 154
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 73: // STATE 156
		;
		((P1 *)_this)->outstanding = trpt->bup.oval;
		;
		goto R999;

	case 74: // STATE 158
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 75: // STATE 160
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 76: // STATE 162
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 77: // STATE 164
		;
		_m = unsend(((P1 *)_this)->ir_chan_1);
		;
		goto R999;

	case 78: // STATE 167
		;
		p_restor(II);
		;
		;
		goto R999;

		 /* PROC IRP_0 */

	case 79: // STATE 1
		;
		XX = 1;
		unrecv(((P0 *)_this)->ir_chan_0, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 80: // STATE 3
		;
		_m = unsend(((P0 *)_this)->ir_chan_1);
		;
		goto R999;

	case 81: // STATE 6
		;
		p_restor(II);
		;
		;
		goto R999;
	}

