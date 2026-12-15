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

		 /* PROC DCCP */

	case 7: // STATE 1
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 8: // STATE 3
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 9: // STATE 7
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 10: // STATE 8
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 11: // STATE 10
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 12: // STATE 12
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 13: // STATE 13
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 14: // STATE 15
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 15: // STATE 16
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 16: // STATE 18
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 17: // STATE 19
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 18: // STATE 21
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 19: // STATE 22
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 20: // STATE 24
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 21: // STATE 25
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 22: // STATE 27
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 23: // STATE 28
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 24: // STATE 30
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 25: // STATE 31
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 26: // STATE 33
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 27: // STATE 34
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 29: // STATE 40
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 30: // STATE 41
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 31: // STATE 42
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 32: // STATE 44
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 33: // STATE 46
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 34: // STATE 47
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 35: // STATE 49
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 36: // STATE 50
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 37: // STATE 52
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 38: // STATE 53
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 39: // STATE 55
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 40: // STATE 56
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 41: // STATE 58
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 42: // STATE 59
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 43: // STATE 61
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 44: // STATE 62
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 45: // STATE 64
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 46: // STATE 65
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 47: // STATE 67
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 48: // STATE 68
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 49: // STATE 70
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 51: // STATE 76
		;
		((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		goto R999;

	case 52: // STATE 77
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 53: // STATE 79
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 54: // STATE 81
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 55: // STATE 82
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 56: // STATE 83
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 57: // STATE 84
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 58: // STATE 85
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 59: // STATE 86
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 60: // STATE 87
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 61: // STATE 88
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 62: // STATE 90
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 63: // STATE 91
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 64: // STATE 93
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 65: // STATE 95
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 66: // STATE 96
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 67: // STATE 97
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;
;
		;
		
	case 69: // STATE 100
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 70: // STATE 105
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 71: // STATE 106
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 72: // STATE 111
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 73: // STATE 112
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 74: // STATE 114
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 75: // STATE 115
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 76: // STATE 117
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 78: // STATE 120
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 79: // STATE 121
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 80: // STATE 123
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 81: // STATE 124
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 82: // STATE 126
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 83: // STATE 128
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 84: // STATE 129
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 85: // STATE 130
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 86: // STATE 131
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 87: // STATE 132
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 88: // STATE 134
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 89: // STATE 135
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 90: // STATE 137
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 91: // STATE 142
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 92: // STATE 143
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 93: // STATE 144
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 94: // STATE 145
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 95: // STATE 146
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 96: // STATE 147
		;
	/* 0 */	((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		;
		goto R999;

	case 97: // STATE 148
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 98: // STATE 150
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 99: // STATE 151
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 100: // STATE 153
		;
	/* 0 */	((P1 *)_this)->I_am_active = trpt->bup.oval;
		;
		;
		goto R999;

	case 101: // STATE 154
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 102: // STATE 156
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 103: // STATE 157
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 104: // STATE 160
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 105: // STATE 161
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 106: // STATE 162
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 107: // STATE 163
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 108: // STATE 164
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 109: // STATE 166
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 110: // STATE 167
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 111: // STATE 168
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 112: // STATE 172
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 113: // STATE 173
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 114: // STATE 175
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 115: // STATE 177
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 116: // STATE 178
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 117: // STATE 179
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 118: // STATE 180
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 119: // STATE 181
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 120: // STATE 182
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 121: // STATE 183
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 122: // STATE 184
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 123: // STATE 185
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 124: // STATE 186
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 125: // STATE 187
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 126: // STATE 188
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
	case 128: // STATE 194
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 3, 1);
		;
		;
		goto R999;

	case 129: // STATE 196
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 4, 1);
		;
		;
		goto R999;

	case 130: // STATE 197
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 131: // STATE 199
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 8, 1);
		;
		;
		goto R999;

	case 132: // STATE 200
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 6, 1);
		;
		;
		goto R999;

	case 133: // STATE 201
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 7, 1);
		;
		;
		goto R999;

	case 134: // STATE 202
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 5, 1);
		;
		;
		goto R999;

	case 135: // STATE 203
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 10, 1);
		;
		;
		goto R999;

	case 136: // STATE 204
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 137: // STATE 205
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 9, 1);
		;
		;
		goto R999;

	case 138: // STATE 206
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 139: // STATE 207
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 2, 1);
		;
		;
		goto R999;

	case 140: // STATE 208
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;

	case 141: // STATE 209
		;
		XX = 1;
		unrecv(((P1 *)_this)->rcv, XX-1, 0, 1, 1);
		;
		;
		goto R999;

	case 142: // STATE 210
		;
		_m = unsend(((P1 *)_this)->snd);
		;
		goto R999;
;
		;
		
		 /* PROC Network */

	case 144: // STATE 1
		;
		XX = 1;
		unrecv(now.AtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 145: // STATE 2
		;
		_m = unsend(now.NtoB);
		;
		goto R999;

	case 146: // STATE 7
		;
		XX = 1;
		unrecv(now.BtoN, XX-1, 0, ((P0 *)_this)->msg, 1);
		((P0 *)_this)->msg = trpt->bup.oval;
		;
		;
		goto R999;

	case 147: // STATE 8
		;
		_m = unsend(now.NtoA);
		;
		goto R999;

	case 148: // STATE 16
		;
		p_restor(II);
		;
		;
		goto R999;
	}

