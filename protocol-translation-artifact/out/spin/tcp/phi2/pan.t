#ifdef PEG
struct T_SRC {
	char *fl; int ln;
} T_SRC[NTRANS];

void
tr_2_src(int m, char *file, int ln)
{	T_SRC[m].fl = file;
	T_SRC[m].ln = ln;
}

void
putpeg(int n, int m)
{	printf("%5d	trans %4d ", m, n);
	printf("%s:%d\n",
		T_SRC[n].fl, T_SRC[n].ln);
}
#endif

void
settable(void)
{	Trans *T;
	Trans *settr(int, int, int, int, int, char *, int, int, int);

	trans = (Trans ***) emalloc(5*sizeof(Trans **));

	/* proctype 3: phi2 */

	trans[3] = (Trans **) emalloc(574*sizeof(Trans *));

	trans[3][166]	= settr(252,0,165,1,0,".(goto)", 0, 2, 0);
	T = trans[3][165] = settr(251,0,0,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,1,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,3,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,5,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,7,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,9,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,11,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,13,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,15,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,17,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,19,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,21,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,23,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,25,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,27,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,29,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,31,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,33,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,35,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,37,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,39,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,41,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,43,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,45,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,47,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,49,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,51,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,53,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,55,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,57,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,59,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,61,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,63,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,65,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,67,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,69,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,71,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,73,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,75,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,77,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,79,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,81,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,83,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,85,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,87,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,89,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,91,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,93,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,95,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,97,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,99,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,101,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,103,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,105,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,107,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,109,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,111,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,113,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,115,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,117,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,119,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,121,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,123,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,125,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,127,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,129,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,131,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,133,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,135,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,137,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,139,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,141,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,143,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,145,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,147,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,149,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,151,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,153,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,155,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,157,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,159,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(251,0,161,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(251,0,163,0,0,"DO", 0, 2, 0);
	trans[3][1]	= settr(87,0,170,3,0,"(((state[0]==9)&&(state[1]==9)))", 1, 2, 0);
	trans[3][2]	= settr(88,0,170,1,0,"goto accept_S22", 0, 2, 0);
	trans[3][3]	= settr(89,0,175,4,0,"(((state[0]==9)&&(state[1]==8)))", 1, 2, 0);
	trans[3][4]	= settr(90,0,175,1,0,"goto accept_S33", 0, 2, 0);
	trans[3][5]	= settr(91,0,180,5,0,"(((state[0]==9)&&(state[1]==7)))", 1, 2, 0);
	trans[3][6]	= settr(92,0,180,1,0,"goto accept_S40", 0, 2, 0);
	trans[3][7]	= settr(93,0,185,6,0,"(((state[0]==9)&&(state[1]==6)))", 1, 2, 0);
	trans[3][8]	= settr(94,0,185,1,0,"goto accept_S47", 0, 2, 0);
	trans[3][9]	= settr(95,0,190,7,0,"(((state[0]==9)&&(state[1]==5)))", 1, 2, 0);
	trans[3][10]	= settr(96,0,190,1,0,"goto accept_S54", 0, 2, 0);
	trans[3][11]	= settr(97,0,195,8,0,"(((state[0]==9)&&(state[1]==4)))", 1, 2, 0);
	trans[3][12]	= settr(98,0,195,1,0,"goto accept_S61", 0, 2, 0);
	trans[3][13]	= settr(99,0,200,9,0,"(((state[0]==9)&&(state[1]==3)))", 1, 2, 0);
	trans[3][14]	= settr(100,0,200,1,0,"goto accept_S68", 0, 2, 0);
	trans[3][15]	= settr(101,0,205,10,0,"(((state[0]==9)&&(state[1]==2)))", 1, 2, 0);
	trans[3][16]	= settr(102,0,205,1,0,"goto accept_S75", 0, 2, 0);
	trans[3][17]	= settr(103,0,210,11,0,"(((state[0]==9)&&(state[1]==10)))", 1, 2, 0);
	trans[3][18]	= settr(104,0,210,1,0,"goto accept_S82", 0, 2, 0);
	trans[3][19]	= settr(105,0,215,12,0,"(((state[0]==8)&&(state[1]==9)))", 1, 2, 0);
	trans[3][20]	= settr(106,0,215,1,0,"goto accept_S98", 0, 2, 0);
	trans[3][21]	= settr(107,0,220,13,0,"(((state[0]==8)&&(state[1]==8)))", 1, 2, 0);
	trans[3][22]	= settr(108,0,220,1,0,"goto accept_S109", 0, 2, 0);
	trans[3][23]	= settr(109,0,225,14,0,"(((state[0]==8)&&(state[1]==7)))", 1, 2, 0);
	trans[3][24]	= settr(110,0,225,1,0,"goto accept_S116", 0, 2, 0);
	trans[3][25]	= settr(111,0,230,15,0,"(((state[0]==8)&&(state[1]==6)))", 1, 2, 0);
	trans[3][26]	= settr(112,0,230,1,0,"goto accept_S123", 0, 2, 0);
	trans[3][27]	= settr(113,0,235,16,0,"(((state[0]==8)&&(state[1]==5)))", 1, 2, 0);
	trans[3][28]	= settr(114,0,235,1,0,"goto accept_S130", 0, 2, 0);
	trans[3][29]	= settr(115,0,240,17,0,"(((state[0]==8)&&(state[1]==4)))", 1, 2, 0);
	trans[3][30]	= settr(116,0,240,1,0,"goto accept_S137", 0, 2, 0);
	trans[3][31]	= settr(117,0,245,18,0,"(((state[0]==8)&&(state[1]==3)))", 1, 2, 0);
	trans[3][32]	= settr(118,0,245,1,0,"goto accept_S144", 0, 2, 0);
	trans[3][33]	= settr(119,0,250,19,0,"(((state[0]==8)&&(state[1]==2)))", 1, 2, 0);
	trans[3][34]	= settr(120,0,250,1,0,"goto accept_S151", 0, 2, 0);
	trans[3][35]	= settr(121,0,255,20,0,"(((state[0]==8)&&(state[1]==10)))", 1, 2, 0);
	trans[3][36]	= settr(122,0,255,1,0,"goto accept_S158", 0, 2, 0);
	trans[3][37]	= settr(123,0,260,21,0,"(((state[0]==7)&&(state[1]==9)))", 1, 2, 0);
	trans[3][38]	= settr(124,0,260,1,0,"goto accept_S174", 0, 2, 0);
	trans[3][39]	= settr(125,0,265,22,0,"(((state[0]==7)&&(state[1]==8)))", 1, 2, 0);
	trans[3][40]	= settr(126,0,265,1,0,"goto accept_S185", 0, 2, 0);
	trans[3][41]	= settr(127,0,270,23,0,"(((state[0]==7)&&(state[1]==7)))", 1, 2, 0);
	trans[3][42]	= settr(128,0,270,1,0,"goto accept_S192", 0, 2, 0);
	trans[3][43]	= settr(129,0,275,24,0,"(((state[0]==7)&&(state[1]==6)))", 1, 2, 0);
	trans[3][44]	= settr(130,0,275,1,0,"goto accept_S199", 0, 2, 0);
	trans[3][45]	= settr(131,0,280,25,0,"(((state[0]==7)&&(state[1]==5)))", 1, 2, 0);
	trans[3][46]	= settr(132,0,280,1,0,"goto accept_S206", 0, 2, 0);
	trans[3][47]	= settr(133,0,285,26,0,"(((state[0]==7)&&(state[1]==4)))", 1, 2, 0);
	trans[3][48]	= settr(134,0,285,1,0,"goto accept_S213", 0, 2, 0);
	trans[3][49]	= settr(135,0,290,27,0,"(((state[0]==7)&&(state[1]==3)))", 1, 2, 0);
	trans[3][50]	= settr(136,0,290,1,0,"goto accept_S220", 0, 2, 0);
	trans[3][51]	= settr(137,0,295,28,0,"(((state[0]==7)&&(state[1]==2)))", 1, 2, 0);
	trans[3][52]	= settr(138,0,295,1,0,"goto accept_S227", 0, 2, 0);
	trans[3][53]	= settr(139,0,300,29,0,"(((state[0]==7)&&(state[1]==10)))", 1, 2, 0);
	trans[3][54]	= settr(140,0,300,1,0,"goto accept_S234", 0, 2, 0);
	trans[3][55]	= settr(141,0,305,30,0,"(((state[0]==6)&&(state[1]==9)))", 1, 2, 0);
	trans[3][56]	= settr(142,0,305,1,0,"goto accept_S250", 0, 2, 0);
	trans[3][57]	= settr(143,0,310,31,0,"(((state[0]==6)&&(state[1]==8)))", 1, 2, 0);
	trans[3][58]	= settr(144,0,310,1,0,"goto accept_S261", 0, 2, 0);
	trans[3][59]	= settr(145,0,315,32,0,"(((state[0]==6)&&(state[1]==7)))", 1, 2, 0);
	trans[3][60]	= settr(146,0,315,1,0,"goto accept_S268", 0, 2, 0);
	trans[3][61]	= settr(147,0,320,33,0,"(((state[0]==6)&&(state[1]==6)))", 1, 2, 0);
	trans[3][62]	= settr(148,0,320,1,0,"goto accept_S275", 0, 2, 0);
	trans[3][63]	= settr(149,0,325,34,0,"(((state[0]==6)&&(state[1]==5)))", 1, 2, 0);
	trans[3][64]	= settr(150,0,325,1,0,"goto accept_S282", 0, 2, 0);
	trans[3][65]	= settr(151,0,330,35,0,"(((state[0]==6)&&(state[1]==4)))", 1, 2, 0);
	trans[3][66]	= settr(152,0,330,1,0,"goto accept_S289", 0, 2, 0);
	trans[3][67]	= settr(153,0,335,36,0,"(((state[0]==6)&&(state[1]==3)))", 1, 2, 0);
	trans[3][68]	= settr(154,0,335,1,0,"goto accept_S296", 0, 2, 0);
	trans[3][69]	= settr(155,0,340,37,0,"(((state[0]==6)&&(state[1]==2)))", 1, 2, 0);
	trans[3][70]	= settr(156,0,340,1,0,"goto accept_S303", 0, 2, 0);
	trans[3][71]	= settr(157,0,345,38,0,"(((state[0]==6)&&(state[1]==10)))", 1, 2, 0);
	trans[3][72]	= settr(158,0,345,1,0,"goto accept_S310", 0, 2, 0);
	trans[3][73]	= settr(159,0,350,39,0,"(((state[0]==5)&&(state[1]==9)))", 1, 2, 0);
	trans[3][74]	= settr(160,0,350,1,0,"goto accept_S326", 0, 2, 0);
	trans[3][75]	= settr(161,0,355,40,0,"(((state[0]==5)&&(state[1]==8)))", 1, 2, 0);
	trans[3][76]	= settr(162,0,355,1,0,"goto accept_S337", 0, 2, 0);
	trans[3][77]	= settr(163,0,360,41,0,"(((state[0]==5)&&(state[1]==7)))", 1, 2, 0);
	trans[3][78]	= settr(164,0,360,1,0,"goto accept_S344", 0, 2, 0);
	trans[3][79]	= settr(165,0,365,42,0,"(((state[0]==5)&&(state[1]==6)))", 1, 2, 0);
	trans[3][80]	= settr(166,0,365,1,0,"goto accept_S351", 0, 2, 0);
	trans[3][81]	= settr(167,0,370,43,0,"(((state[0]==5)&&(state[1]==5)))", 1, 2, 0);
	trans[3][82]	= settr(168,0,370,1,0,"goto accept_S358", 0, 2, 0);
	trans[3][83]	= settr(169,0,375,44,0,"(((state[0]==5)&&(state[1]==4)))", 1, 2, 0);
	trans[3][84]	= settr(170,0,375,1,0,"goto accept_S365", 0, 2, 0);
	trans[3][85]	= settr(171,0,380,45,0,"(((state[0]==5)&&(state[1]==3)))", 1, 2, 0);
	trans[3][86]	= settr(172,0,380,1,0,"goto accept_S372", 0, 2, 0);
	trans[3][87]	= settr(173,0,385,46,0,"(((state[0]==5)&&(state[1]==2)))", 1, 2, 0);
	trans[3][88]	= settr(174,0,385,1,0,"goto accept_S379", 0, 2, 0);
	trans[3][89]	= settr(175,0,390,47,0,"(((state[0]==5)&&(state[1]==10)))", 1, 2, 0);
	trans[3][90]	= settr(176,0,390,1,0,"goto accept_S386", 0, 2, 0);
	trans[3][91]	= settr(177,0,395,48,0,"(((state[0]==4)&&(state[1]==9)))", 1, 2, 0);
	trans[3][92]	= settr(178,0,395,1,0,"goto accept_S402", 0, 2, 0);
	trans[3][93]	= settr(179,0,400,49,0,"(((state[0]==4)&&(state[1]==8)))", 1, 2, 0);
	trans[3][94]	= settr(180,0,400,1,0,"goto accept_S413", 0, 2, 0);
	trans[3][95]	= settr(181,0,405,50,0,"(((state[0]==4)&&(state[1]==7)))", 1, 2, 0);
	trans[3][96]	= settr(182,0,405,1,0,"goto accept_S420", 0, 2, 0);
	trans[3][97]	= settr(183,0,410,51,0,"(((state[0]==4)&&(state[1]==6)))", 1, 2, 0);
	trans[3][98]	= settr(184,0,410,1,0,"goto accept_S427", 0, 2, 0);
	trans[3][99]	= settr(185,0,415,52,0,"(((state[0]==4)&&(state[1]==5)))", 1, 2, 0);
	trans[3][100]	= settr(186,0,415,1,0,"goto accept_S434", 0, 2, 0);
	trans[3][101]	= settr(187,0,420,53,0,"(((state[0]==4)&&(state[1]==4)))", 1, 2, 0);
	trans[3][102]	= settr(188,0,420,1,0,"goto accept_S441", 0, 2, 0);
	trans[3][103]	= settr(189,0,425,54,0,"(((state[0]==4)&&(state[1]==3)))", 1, 2, 0);
	trans[3][104]	= settr(190,0,425,1,0,"goto accept_S448", 0, 2, 0);
	trans[3][105]	= settr(191,0,430,55,0,"(((state[0]==4)&&(state[1]==2)))", 1, 2, 0);
	trans[3][106]	= settr(192,0,430,1,0,"goto accept_S455", 0, 2, 0);
	trans[3][107]	= settr(193,0,435,56,0,"(((state[0]==4)&&(state[1]==10)))", 1, 2, 0);
	trans[3][108]	= settr(194,0,435,1,0,"goto accept_S462", 0, 2, 0);
	trans[3][109]	= settr(195,0,440,57,0,"(((state[0]==3)&&(state[1]==9)))", 1, 2, 0);
	trans[3][110]	= settr(196,0,440,1,0,"goto accept_S478", 0, 2, 0);
	trans[3][111]	= settr(197,0,445,58,0,"(((state[0]==3)&&(state[1]==8)))", 1, 2, 0);
	trans[3][112]	= settr(198,0,445,1,0,"goto accept_S489", 0, 2, 0);
	trans[3][113]	= settr(199,0,450,59,0,"(((state[0]==3)&&(state[1]==7)))", 1, 2, 0);
	trans[3][114]	= settr(200,0,450,1,0,"goto accept_S496", 0, 2, 0);
	trans[3][115]	= settr(201,0,455,60,0,"(((state[0]==3)&&(state[1]==6)))", 1, 2, 0);
	trans[3][116]	= settr(202,0,455,1,0,"goto accept_S503", 0, 2, 0);
	trans[3][117]	= settr(203,0,460,61,0,"(((state[0]==3)&&(state[1]==5)))", 1, 2, 0);
	trans[3][118]	= settr(204,0,460,1,0,"goto accept_S510", 0, 2, 0);
	trans[3][119]	= settr(205,0,465,62,0,"(((state[0]==3)&&(state[1]==4)))", 1, 2, 0);
	trans[3][120]	= settr(206,0,465,1,0,"goto accept_S517", 0, 2, 0);
	trans[3][121]	= settr(207,0,470,63,0,"(((state[0]==3)&&(state[1]==3)))", 1, 2, 0);
	trans[3][122]	= settr(208,0,470,1,0,"goto accept_S524", 0, 2, 0);
	trans[3][123]	= settr(209,0,475,64,0,"(((state[0]==3)&&(state[1]==2)))", 1, 2, 0);
	trans[3][124]	= settr(210,0,475,1,0,"goto accept_S531", 0, 2, 0);
	trans[3][125]	= settr(211,0,480,65,0,"(((state[0]==3)&&(state[1]==10)))", 1, 2, 0);
	trans[3][126]	= settr(212,0,480,1,0,"goto accept_S538", 0, 2, 0);
	trans[3][127]	= settr(213,0,485,66,0,"(((state[0]==2)&&(state[1]==9)))", 1, 2, 0);
	trans[3][128]	= settr(214,0,485,1,0,"goto accept_S554", 0, 2, 0);
	trans[3][129]	= settr(215,0,490,67,0,"(((state[0]==2)&&(state[1]==8)))", 1, 2, 0);
	trans[3][130]	= settr(216,0,490,1,0,"goto accept_S565", 0, 2, 0);
	trans[3][131]	= settr(217,0,495,68,0,"(((state[0]==2)&&(state[1]==7)))", 1, 2, 0);
	trans[3][132]	= settr(218,0,495,1,0,"goto accept_S572", 0, 2, 0);
	trans[3][133]	= settr(219,0,500,69,0,"(((state[0]==2)&&(state[1]==6)))", 1, 2, 0);
	trans[3][134]	= settr(220,0,500,1,0,"goto accept_S579", 0, 2, 0);
	trans[3][135]	= settr(221,0,505,70,0,"(((state[0]==2)&&(state[1]==5)))", 1, 2, 0);
	trans[3][136]	= settr(222,0,505,1,0,"goto accept_S586", 0, 2, 0);
	trans[3][137]	= settr(223,0,510,71,0,"(((state[0]==2)&&(state[1]==4)))", 1, 2, 0);
	trans[3][138]	= settr(224,0,510,1,0,"goto accept_S593", 0, 2, 0);
	trans[3][139]	= settr(225,0,515,72,0,"(((state[0]==2)&&(state[1]==3)))", 1, 2, 0);
	trans[3][140]	= settr(226,0,515,1,0,"goto accept_S600", 0, 2, 0);
	trans[3][141]	= settr(227,0,520,73,0,"(((state[0]==2)&&(state[1]==2)))", 1, 2, 0);
	trans[3][142]	= settr(228,0,520,1,0,"goto accept_S607", 0, 2, 0);
	trans[3][143]	= settr(229,0,525,74,0,"(((state[0]==2)&&(state[1]==10)))", 1, 2, 0);
	trans[3][144]	= settr(230,0,525,1,0,"goto accept_S614", 0, 2, 0);
	trans[3][145]	= settr(231,0,530,75,0,"(((state[0]==10)&&(state[1]==9)))", 1, 2, 0);
	trans[3][146]	= settr(232,0,530,1,0,"goto accept_S630", 0, 2, 0);
	trans[3][147]	= settr(233,0,535,76,0,"(((state[0]==10)&&(state[1]==8)))", 1, 2, 0);
	trans[3][148]	= settr(234,0,535,1,0,"goto accept_S641", 0, 2, 0);
	trans[3][149]	= settr(235,0,540,77,0,"(((state[0]==10)&&(state[1]==7)))", 1, 2, 0);
	trans[3][150]	= settr(236,0,540,1,0,"goto accept_S648", 0, 2, 0);
	trans[3][151]	= settr(237,0,545,78,0,"(((state[0]==10)&&(state[1]==6)))", 1, 2, 0);
	trans[3][152]	= settr(238,0,545,1,0,"goto accept_S655", 0, 2, 0);
	trans[3][153]	= settr(239,0,550,79,0,"(((state[0]==10)&&(state[1]==5)))", 1, 2, 0);
	trans[3][154]	= settr(240,0,550,1,0,"goto accept_S662", 0, 2, 0);
	trans[3][155]	= settr(241,0,555,80,0,"(((state[0]==10)&&(state[1]==4)))", 1, 2, 0);
	trans[3][156]	= settr(242,0,555,1,0,"goto accept_S669", 0, 2, 0);
	trans[3][157]	= settr(243,0,560,81,0,"(((state[0]==10)&&(state[1]==3)))", 1, 2, 0);
	trans[3][158]	= settr(244,0,560,1,0,"goto accept_S676", 0, 2, 0);
	trans[3][159]	= settr(245,0,565,82,0,"(((state[0]==10)&&(state[1]==2)))", 1, 2, 0);
	trans[3][160]	= settr(246,0,565,1,0,"goto accept_S683", 0, 2, 0);
	trans[3][161]	= settr(247,0,570,83,0,"(((state[0]==10)&&(state[1]==10)))", 1, 2, 0);
	trans[3][162]	= settr(248,0,570,1,0,"goto accept_S690", 0, 2, 0);
	trans[3][163]	= settr(249,0,165,1,0,"(1)", 0, 2, 0);
	trans[3][164]	= settr(250,0,165,1,0,"goto T0_init", 0, 2, 0);
	trans[3][167]	= settr(253,0,170,1,0,"break", 0, 2, 0);
	trans[3][171]	= settr(257,0,170,1,0,".(goto)", 0, 2, 0);
	T = trans[3][170] = settr(256,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(256,0,168,0,0,"DO", 0, 2, 0);
	trans[3][168]	= settr(254,0,170,84,0,"(((state[0]==9)&&(state[1]==9)))", 1, 2, 0);
	trans[3][169]	= settr(255,0,170,1,0,"goto accept_S22", 0, 2, 0);
	trans[3][172]	= settr(258,0,175,1,0,"break", 0, 2, 0);
	trans[3][176]	= settr(262,0,175,1,0,".(goto)", 0, 2, 0);
	T = trans[3][175] = settr(261,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(261,0,173,0,0,"DO", 0, 2, 0);
	trans[3][173]	= settr(259,0,175,85,0,"(((state[0]==9)&&(state[1]==8)))", 1, 2, 0);
	trans[3][174]	= settr(260,0,175,1,0,"goto accept_S33", 0, 2, 0);
	trans[3][177]	= settr(263,0,180,1,0,"break", 0, 2, 0);
	trans[3][181]	= settr(267,0,180,1,0,".(goto)", 0, 2, 0);
	T = trans[3][180] = settr(266,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(266,0,178,0,0,"DO", 0, 2, 0);
	trans[3][178]	= settr(264,0,180,86,0,"(((state[0]==9)&&(state[1]==7)))", 1, 2, 0);
	trans[3][179]	= settr(265,0,180,1,0,"goto accept_S40", 0, 2, 0);
	trans[3][182]	= settr(268,0,185,1,0,"break", 0, 2, 0);
	trans[3][186]	= settr(272,0,185,1,0,".(goto)", 0, 2, 0);
	T = trans[3][185] = settr(271,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(271,0,183,0,0,"DO", 0, 2, 0);
	trans[3][183]	= settr(269,0,185,87,0,"(((state[0]==9)&&(state[1]==6)))", 1, 2, 0);
	trans[3][184]	= settr(270,0,185,1,0,"goto accept_S47", 0, 2, 0);
	trans[3][187]	= settr(273,0,190,1,0,"break", 0, 2, 0);
	trans[3][191]	= settr(277,0,190,1,0,".(goto)", 0, 2, 0);
	T = trans[3][190] = settr(276,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(276,0,188,0,0,"DO", 0, 2, 0);
	trans[3][188]	= settr(274,0,190,88,0,"(((state[0]==9)&&(state[1]==5)))", 1, 2, 0);
	trans[3][189]	= settr(275,0,190,1,0,"goto accept_S54", 0, 2, 0);
	trans[3][192]	= settr(278,0,195,1,0,"break", 0, 2, 0);
	trans[3][196]	= settr(282,0,195,1,0,".(goto)", 0, 2, 0);
	T = trans[3][195] = settr(281,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(281,0,193,0,0,"DO", 0, 2, 0);
	trans[3][193]	= settr(279,0,195,89,0,"(((state[0]==9)&&(state[1]==4)))", 1, 2, 0);
	trans[3][194]	= settr(280,0,195,1,0,"goto accept_S61", 0, 2, 0);
	trans[3][197]	= settr(283,0,200,1,0,"break", 0, 2, 0);
	trans[3][201]	= settr(287,0,200,1,0,".(goto)", 0, 2, 0);
	T = trans[3][200] = settr(286,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(286,0,198,0,0,"DO", 0, 2, 0);
	trans[3][198]	= settr(284,0,200,90,0,"(((state[0]==9)&&(state[1]==3)))", 1, 2, 0);
	trans[3][199]	= settr(285,0,200,1,0,"goto accept_S68", 0, 2, 0);
	trans[3][202]	= settr(288,0,205,1,0,"break", 0, 2, 0);
	trans[3][206]	= settr(292,0,205,1,0,".(goto)", 0, 2, 0);
	T = trans[3][205] = settr(291,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(291,0,203,0,0,"DO", 0, 2, 0);
	trans[3][203]	= settr(289,0,205,91,0,"(((state[0]==9)&&(state[1]==2)))", 1, 2, 0);
	trans[3][204]	= settr(290,0,205,1,0,"goto accept_S75", 0, 2, 0);
	trans[3][207]	= settr(293,0,210,1,0,"break", 0, 2, 0);
	trans[3][211]	= settr(297,0,210,1,0,".(goto)", 0, 2, 0);
	T = trans[3][210] = settr(296,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(296,0,208,0,0,"DO", 0, 2, 0);
	trans[3][208]	= settr(294,0,210,92,0,"(((state[0]==9)&&(state[1]==10)))", 1, 2, 0);
	trans[3][209]	= settr(295,0,210,1,0,"goto accept_S82", 0, 2, 0);
	trans[3][212]	= settr(298,0,215,1,0,"break", 0, 2, 0);
	trans[3][216]	= settr(302,0,215,1,0,".(goto)", 0, 2, 0);
	T = trans[3][215] = settr(301,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(301,0,213,0,0,"DO", 0, 2, 0);
	trans[3][213]	= settr(299,0,215,93,0,"(((state[0]==8)&&(state[1]==9)))", 1, 2, 0);
	trans[3][214]	= settr(300,0,215,1,0,"goto accept_S98", 0, 2, 0);
	trans[3][217]	= settr(303,0,220,1,0,"break", 0, 2, 0);
	trans[3][221]	= settr(307,0,220,1,0,".(goto)", 0, 2, 0);
	T = trans[3][220] = settr(306,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(306,0,218,0,0,"DO", 0, 2, 0);
	trans[3][218]	= settr(304,0,220,94,0,"(((state[0]==8)&&(state[1]==8)))", 1, 2, 0);
	trans[3][219]	= settr(305,0,220,1,0,"goto accept_S109", 0, 2, 0);
	trans[3][222]	= settr(308,0,225,1,0,"break", 0, 2, 0);
	trans[3][226]	= settr(312,0,225,1,0,".(goto)", 0, 2, 0);
	T = trans[3][225] = settr(311,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(311,0,223,0,0,"DO", 0, 2, 0);
	trans[3][223]	= settr(309,0,225,95,0,"(((state[0]==8)&&(state[1]==7)))", 1, 2, 0);
	trans[3][224]	= settr(310,0,225,1,0,"goto accept_S116", 0, 2, 0);
	trans[3][227]	= settr(313,0,230,1,0,"break", 0, 2, 0);
	trans[3][231]	= settr(317,0,230,1,0,".(goto)", 0, 2, 0);
	T = trans[3][230] = settr(316,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(316,0,228,0,0,"DO", 0, 2, 0);
	trans[3][228]	= settr(314,0,230,96,0,"(((state[0]==8)&&(state[1]==6)))", 1, 2, 0);
	trans[3][229]	= settr(315,0,230,1,0,"goto accept_S123", 0, 2, 0);
	trans[3][232]	= settr(318,0,235,1,0,"break", 0, 2, 0);
	trans[3][236]	= settr(322,0,235,1,0,".(goto)", 0, 2, 0);
	T = trans[3][235] = settr(321,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(321,0,233,0,0,"DO", 0, 2, 0);
	trans[3][233]	= settr(319,0,235,97,0,"(((state[0]==8)&&(state[1]==5)))", 1, 2, 0);
	trans[3][234]	= settr(320,0,235,1,0,"goto accept_S130", 0, 2, 0);
	trans[3][237]	= settr(323,0,240,1,0,"break", 0, 2, 0);
	trans[3][241]	= settr(327,0,240,1,0,".(goto)", 0, 2, 0);
	T = trans[3][240] = settr(326,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(326,0,238,0,0,"DO", 0, 2, 0);
	trans[3][238]	= settr(324,0,240,98,0,"(((state[0]==8)&&(state[1]==4)))", 1, 2, 0);
	trans[3][239]	= settr(325,0,240,1,0,"goto accept_S137", 0, 2, 0);
	trans[3][242]	= settr(328,0,245,1,0,"break", 0, 2, 0);
	trans[3][246]	= settr(332,0,245,1,0,".(goto)", 0, 2, 0);
	T = trans[3][245] = settr(331,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(331,0,243,0,0,"DO", 0, 2, 0);
	trans[3][243]	= settr(329,0,245,99,0,"(((state[0]==8)&&(state[1]==3)))", 1, 2, 0);
	trans[3][244]	= settr(330,0,245,1,0,"goto accept_S144", 0, 2, 0);
	trans[3][247]	= settr(333,0,250,1,0,"break", 0, 2, 0);
	trans[3][251]	= settr(337,0,250,1,0,".(goto)", 0, 2, 0);
	T = trans[3][250] = settr(336,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(336,0,248,0,0,"DO", 0, 2, 0);
	trans[3][248]	= settr(334,0,250,100,0,"(((state[0]==8)&&(state[1]==2)))", 1, 2, 0);
	trans[3][249]	= settr(335,0,250,1,0,"goto accept_S151", 0, 2, 0);
	trans[3][252]	= settr(338,0,255,1,0,"break", 0, 2, 0);
	trans[3][256]	= settr(342,0,255,1,0,".(goto)", 0, 2, 0);
	T = trans[3][255] = settr(341,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(341,0,253,0,0,"DO", 0, 2, 0);
	trans[3][253]	= settr(339,0,255,101,0,"(((state[0]==8)&&(state[1]==10)))", 1, 2, 0);
	trans[3][254]	= settr(340,0,255,1,0,"goto accept_S158", 0, 2, 0);
	trans[3][257]	= settr(343,0,260,1,0,"break", 0, 2, 0);
	trans[3][261]	= settr(347,0,260,1,0,".(goto)", 0, 2, 0);
	T = trans[3][260] = settr(346,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(346,0,258,0,0,"DO", 0, 2, 0);
	trans[3][258]	= settr(344,0,260,102,0,"(((state[0]==7)&&(state[1]==9)))", 1, 2, 0);
	trans[3][259]	= settr(345,0,260,1,0,"goto accept_S174", 0, 2, 0);
	trans[3][262]	= settr(348,0,265,1,0,"break", 0, 2, 0);
	trans[3][266]	= settr(352,0,265,1,0,".(goto)", 0, 2, 0);
	T = trans[3][265] = settr(351,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(351,0,263,0,0,"DO", 0, 2, 0);
	trans[3][263]	= settr(349,0,265,103,0,"(((state[0]==7)&&(state[1]==8)))", 1, 2, 0);
	trans[3][264]	= settr(350,0,265,1,0,"goto accept_S185", 0, 2, 0);
	trans[3][267]	= settr(353,0,270,1,0,"break", 0, 2, 0);
	trans[3][271]	= settr(357,0,270,1,0,".(goto)", 0, 2, 0);
	T = trans[3][270] = settr(356,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(356,0,268,0,0,"DO", 0, 2, 0);
	trans[3][268]	= settr(354,0,270,104,0,"(((state[0]==7)&&(state[1]==7)))", 1, 2, 0);
	trans[3][269]	= settr(355,0,270,1,0,"goto accept_S192", 0, 2, 0);
	trans[3][272]	= settr(358,0,275,1,0,"break", 0, 2, 0);
	trans[3][276]	= settr(362,0,275,1,0,".(goto)", 0, 2, 0);
	T = trans[3][275] = settr(361,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(361,0,273,0,0,"DO", 0, 2, 0);
	trans[3][273]	= settr(359,0,275,105,0,"(((state[0]==7)&&(state[1]==6)))", 1, 2, 0);
	trans[3][274]	= settr(360,0,275,1,0,"goto accept_S199", 0, 2, 0);
	trans[3][277]	= settr(363,0,280,1,0,"break", 0, 2, 0);
	trans[3][281]	= settr(367,0,280,1,0,".(goto)", 0, 2, 0);
	T = trans[3][280] = settr(366,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(366,0,278,0,0,"DO", 0, 2, 0);
	trans[3][278]	= settr(364,0,280,106,0,"(((state[0]==7)&&(state[1]==5)))", 1, 2, 0);
	trans[3][279]	= settr(365,0,280,1,0,"goto accept_S206", 0, 2, 0);
	trans[3][282]	= settr(368,0,285,1,0,"break", 0, 2, 0);
	trans[3][286]	= settr(372,0,285,1,0,".(goto)", 0, 2, 0);
	T = trans[3][285] = settr(371,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(371,0,283,0,0,"DO", 0, 2, 0);
	trans[3][283]	= settr(369,0,285,107,0,"(((state[0]==7)&&(state[1]==4)))", 1, 2, 0);
	trans[3][284]	= settr(370,0,285,1,0,"goto accept_S213", 0, 2, 0);
	trans[3][287]	= settr(373,0,290,1,0,"break", 0, 2, 0);
	trans[3][291]	= settr(377,0,290,1,0,".(goto)", 0, 2, 0);
	T = trans[3][290] = settr(376,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(376,0,288,0,0,"DO", 0, 2, 0);
	trans[3][288]	= settr(374,0,290,108,0,"(((state[0]==7)&&(state[1]==3)))", 1, 2, 0);
	trans[3][289]	= settr(375,0,290,1,0,"goto accept_S220", 0, 2, 0);
	trans[3][292]	= settr(378,0,295,1,0,"break", 0, 2, 0);
	trans[3][296]	= settr(382,0,295,1,0,".(goto)", 0, 2, 0);
	T = trans[3][295] = settr(381,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(381,0,293,0,0,"DO", 0, 2, 0);
	trans[3][293]	= settr(379,0,295,109,0,"(((state[0]==7)&&(state[1]==2)))", 1, 2, 0);
	trans[3][294]	= settr(380,0,295,1,0,"goto accept_S227", 0, 2, 0);
	trans[3][297]	= settr(383,0,300,1,0,"break", 0, 2, 0);
	trans[3][301]	= settr(387,0,300,1,0,".(goto)", 0, 2, 0);
	T = trans[3][300] = settr(386,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(386,0,298,0,0,"DO", 0, 2, 0);
	trans[3][298]	= settr(384,0,300,110,0,"(((state[0]==7)&&(state[1]==10)))", 1, 2, 0);
	trans[3][299]	= settr(385,0,300,1,0,"goto accept_S234", 0, 2, 0);
	trans[3][302]	= settr(388,0,305,1,0,"break", 0, 2, 0);
	trans[3][306]	= settr(392,0,305,1,0,".(goto)", 0, 2, 0);
	T = trans[3][305] = settr(391,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(391,0,303,0,0,"DO", 0, 2, 0);
	trans[3][303]	= settr(389,0,305,111,0,"(((state[0]==6)&&(state[1]==9)))", 1, 2, 0);
	trans[3][304]	= settr(390,0,305,1,0,"goto accept_S250", 0, 2, 0);
	trans[3][307]	= settr(393,0,310,1,0,"break", 0, 2, 0);
	trans[3][311]	= settr(397,0,310,1,0,".(goto)", 0, 2, 0);
	T = trans[3][310] = settr(396,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(396,0,308,0,0,"DO", 0, 2, 0);
	trans[3][308]	= settr(394,0,310,112,0,"(((state[0]==6)&&(state[1]==8)))", 1, 2, 0);
	trans[3][309]	= settr(395,0,310,1,0,"goto accept_S261", 0, 2, 0);
	trans[3][312]	= settr(398,0,315,1,0,"break", 0, 2, 0);
	trans[3][316]	= settr(402,0,315,1,0,".(goto)", 0, 2, 0);
	T = trans[3][315] = settr(401,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(401,0,313,0,0,"DO", 0, 2, 0);
	trans[3][313]	= settr(399,0,315,113,0,"(((state[0]==6)&&(state[1]==7)))", 1, 2, 0);
	trans[3][314]	= settr(400,0,315,1,0,"goto accept_S268", 0, 2, 0);
	trans[3][317]	= settr(403,0,320,1,0,"break", 0, 2, 0);
	trans[3][321]	= settr(407,0,320,1,0,".(goto)", 0, 2, 0);
	T = trans[3][320] = settr(406,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(406,0,318,0,0,"DO", 0, 2, 0);
	trans[3][318]	= settr(404,0,320,114,0,"(((state[0]==6)&&(state[1]==6)))", 1, 2, 0);
	trans[3][319]	= settr(405,0,320,1,0,"goto accept_S275", 0, 2, 0);
	trans[3][322]	= settr(408,0,325,1,0,"break", 0, 2, 0);
	trans[3][326]	= settr(412,0,325,1,0,".(goto)", 0, 2, 0);
	T = trans[3][325] = settr(411,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(411,0,323,0,0,"DO", 0, 2, 0);
	trans[3][323]	= settr(409,0,325,115,0,"(((state[0]==6)&&(state[1]==5)))", 1, 2, 0);
	trans[3][324]	= settr(410,0,325,1,0,"goto accept_S282", 0, 2, 0);
	trans[3][327]	= settr(413,0,330,1,0,"break", 0, 2, 0);
	trans[3][331]	= settr(417,0,330,1,0,".(goto)", 0, 2, 0);
	T = trans[3][330] = settr(416,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(416,0,328,0,0,"DO", 0, 2, 0);
	trans[3][328]	= settr(414,0,330,116,0,"(((state[0]==6)&&(state[1]==4)))", 1, 2, 0);
	trans[3][329]	= settr(415,0,330,1,0,"goto accept_S289", 0, 2, 0);
	trans[3][332]	= settr(418,0,335,1,0,"break", 0, 2, 0);
	trans[3][336]	= settr(422,0,335,1,0,".(goto)", 0, 2, 0);
	T = trans[3][335] = settr(421,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(421,0,333,0,0,"DO", 0, 2, 0);
	trans[3][333]	= settr(419,0,335,117,0,"(((state[0]==6)&&(state[1]==3)))", 1, 2, 0);
	trans[3][334]	= settr(420,0,335,1,0,"goto accept_S296", 0, 2, 0);
	trans[3][337]	= settr(423,0,340,1,0,"break", 0, 2, 0);
	trans[3][341]	= settr(427,0,340,1,0,".(goto)", 0, 2, 0);
	T = trans[3][340] = settr(426,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(426,0,338,0,0,"DO", 0, 2, 0);
	trans[3][338]	= settr(424,0,340,118,0,"(((state[0]==6)&&(state[1]==2)))", 1, 2, 0);
	trans[3][339]	= settr(425,0,340,1,0,"goto accept_S303", 0, 2, 0);
	trans[3][342]	= settr(428,0,345,1,0,"break", 0, 2, 0);
	trans[3][346]	= settr(432,0,345,1,0,".(goto)", 0, 2, 0);
	T = trans[3][345] = settr(431,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(431,0,343,0,0,"DO", 0, 2, 0);
	trans[3][343]	= settr(429,0,345,119,0,"(((state[0]==6)&&(state[1]==10)))", 1, 2, 0);
	trans[3][344]	= settr(430,0,345,1,0,"goto accept_S310", 0, 2, 0);
	trans[3][347]	= settr(433,0,350,1,0,"break", 0, 2, 0);
	trans[3][351]	= settr(437,0,350,1,0,".(goto)", 0, 2, 0);
	T = trans[3][350] = settr(436,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(436,0,348,0,0,"DO", 0, 2, 0);
	trans[3][348]	= settr(434,0,350,120,0,"(((state[0]==5)&&(state[1]==9)))", 1, 2, 0);
	trans[3][349]	= settr(435,0,350,1,0,"goto accept_S326", 0, 2, 0);
	trans[3][352]	= settr(438,0,355,1,0,"break", 0, 2, 0);
	trans[3][356]	= settr(442,0,355,1,0,".(goto)", 0, 2, 0);
	T = trans[3][355] = settr(441,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(441,0,353,0,0,"DO", 0, 2, 0);
	trans[3][353]	= settr(439,0,355,121,0,"(((state[0]==5)&&(state[1]==8)))", 1, 2, 0);
	trans[3][354]	= settr(440,0,355,1,0,"goto accept_S337", 0, 2, 0);
	trans[3][357]	= settr(443,0,360,1,0,"break", 0, 2, 0);
	trans[3][361]	= settr(447,0,360,1,0,".(goto)", 0, 2, 0);
	T = trans[3][360] = settr(446,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(446,0,358,0,0,"DO", 0, 2, 0);
	trans[3][358]	= settr(444,0,360,122,0,"(((state[0]==5)&&(state[1]==7)))", 1, 2, 0);
	trans[3][359]	= settr(445,0,360,1,0,"goto accept_S344", 0, 2, 0);
	trans[3][362]	= settr(448,0,365,1,0,"break", 0, 2, 0);
	trans[3][366]	= settr(452,0,365,1,0,".(goto)", 0, 2, 0);
	T = trans[3][365] = settr(451,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(451,0,363,0,0,"DO", 0, 2, 0);
	trans[3][363]	= settr(449,0,365,123,0,"(((state[0]==5)&&(state[1]==6)))", 1, 2, 0);
	trans[3][364]	= settr(450,0,365,1,0,"goto accept_S351", 0, 2, 0);
	trans[3][367]	= settr(453,0,370,1,0,"break", 0, 2, 0);
	trans[3][371]	= settr(457,0,370,1,0,".(goto)", 0, 2, 0);
	T = trans[3][370] = settr(456,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(456,0,368,0,0,"DO", 0, 2, 0);
	trans[3][368]	= settr(454,0,370,124,0,"(((state[0]==5)&&(state[1]==5)))", 1, 2, 0);
	trans[3][369]	= settr(455,0,370,1,0,"goto accept_S358", 0, 2, 0);
	trans[3][372]	= settr(458,0,375,1,0,"break", 0, 2, 0);
	trans[3][376]	= settr(462,0,375,1,0,".(goto)", 0, 2, 0);
	T = trans[3][375] = settr(461,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(461,0,373,0,0,"DO", 0, 2, 0);
	trans[3][373]	= settr(459,0,375,125,0,"(((state[0]==5)&&(state[1]==4)))", 1, 2, 0);
	trans[3][374]	= settr(460,0,375,1,0,"goto accept_S365", 0, 2, 0);
	trans[3][377]	= settr(463,0,380,1,0,"break", 0, 2, 0);
	trans[3][381]	= settr(467,0,380,1,0,".(goto)", 0, 2, 0);
	T = trans[3][380] = settr(466,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(466,0,378,0,0,"DO", 0, 2, 0);
	trans[3][378]	= settr(464,0,380,126,0,"(((state[0]==5)&&(state[1]==3)))", 1, 2, 0);
	trans[3][379]	= settr(465,0,380,1,0,"goto accept_S372", 0, 2, 0);
	trans[3][382]	= settr(468,0,385,1,0,"break", 0, 2, 0);
	trans[3][386]	= settr(472,0,385,1,0,".(goto)", 0, 2, 0);
	T = trans[3][385] = settr(471,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(471,0,383,0,0,"DO", 0, 2, 0);
	trans[3][383]	= settr(469,0,385,127,0,"(((state[0]==5)&&(state[1]==2)))", 1, 2, 0);
	trans[3][384]	= settr(470,0,385,1,0,"goto accept_S379", 0, 2, 0);
	trans[3][387]	= settr(473,0,390,1,0,"break", 0, 2, 0);
	trans[3][391]	= settr(477,0,390,1,0,".(goto)", 0, 2, 0);
	T = trans[3][390] = settr(476,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(476,0,388,0,0,"DO", 0, 2, 0);
	trans[3][388]	= settr(474,0,390,128,0,"(((state[0]==5)&&(state[1]==10)))", 1, 2, 0);
	trans[3][389]	= settr(475,0,390,1,0,"goto accept_S386", 0, 2, 0);
	trans[3][392]	= settr(478,0,395,1,0,"break", 0, 2, 0);
	trans[3][396]	= settr(482,0,395,1,0,".(goto)", 0, 2, 0);
	T = trans[3][395] = settr(481,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(481,0,393,0,0,"DO", 0, 2, 0);
	trans[3][393]	= settr(479,0,395,129,0,"(((state[0]==4)&&(state[1]==9)))", 1, 2, 0);
	trans[3][394]	= settr(480,0,395,1,0,"goto accept_S402", 0, 2, 0);
	trans[3][397]	= settr(483,0,400,1,0,"break", 0, 2, 0);
	trans[3][401]	= settr(487,0,400,1,0,".(goto)", 0, 2, 0);
	T = trans[3][400] = settr(486,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(486,0,398,0,0,"DO", 0, 2, 0);
	trans[3][398]	= settr(484,0,400,130,0,"(((state[0]==4)&&(state[1]==8)))", 1, 2, 0);
	trans[3][399]	= settr(485,0,400,1,0,"goto accept_S413", 0, 2, 0);
	trans[3][402]	= settr(488,0,405,1,0,"break", 0, 2, 0);
	trans[3][406]	= settr(492,0,405,1,0,".(goto)", 0, 2, 0);
	T = trans[3][405] = settr(491,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(491,0,403,0,0,"DO", 0, 2, 0);
	trans[3][403]	= settr(489,0,405,131,0,"(((state[0]==4)&&(state[1]==7)))", 1, 2, 0);
	trans[3][404]	= settr(490,0,405,1,0,"goto accept_S420", 0, 2, 0);
	trans[3][407]	= settr(493,0,410,1,0,"break", 0, 2, 0);
	trans[3][411]	= settr(497,0,410,1,0,".(goto)", 0, 2, 0);
	T = trans[3][410] = settr(496,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(496,0,408,0,0,"DO", 0, 2, 0);
	trans[3][408]	= settr(494,0,410,132,0,"(((state[0]==4)&&(state[1]==6)))", 1, 2, 0);
	trans[3][409]	= settr(495,0,410,1,0,"goto accept_S427", 0, 2, 0);
	trans[3][412]	= settr(498,0,415,1,0,"break", 0, 2, 0);
	trans[3][416]	= settr(502,0,415,1,0,".(goto)", 0, 2, 0);
	T = trans[3][415] = settr(501,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(501,0,413,0,0,"DO", 0, 2, 0);
	trans[3][413]	= settr(499,0,415,133,0,"(((state[0]==4)&&(state[1]==5)))", 1, 2, 0);
	trans[3][414]	= settr(500,0,415,1,0,"goto accept_S434", 0, 2, 0);
	trans[3][417]	= settr(503,0,420,1,0,"break", 0, 2, 0);
	trans[3][421]	= settr(507,0,420,1,0,".(goto)", 0, 2, 0);
	T = trans[3][420] = settr(506,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(506,0,418,0,0,"DO", 0, 2, 0);
	trans[3][418]	= settr(504,0,420,134,0,"(((state[0]==4)&&(state[1]==4)))", 1, 2, 0);
	trans[3][419]	= settr(505,0,420,1,0,"goto accept_S441", 0, 2, 0);
	trans[3][422]	= settr(508,0,425,1,0,"break", 0, 2, 0);
	trans[3][426]	= settr(512,0,425,1,0,".(goto)", 0, 2, 0);
	T = trans[3][425] = settr(511,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(511,0,423,0,0,"DO", 0, 2, 0);
	trans[3][423]	= settr(509,0,425,135,0,"(((state[0]==4)&&(state[1]==3)))", 1, 2, 0);
	trans[3][424]	= settr(510,0,425,1,0,"goto accept_S448", 0, 2, 0);
	trans[3][427]	= settr(513,0,430,1,0,"break", 0, 2, 0);
	trans[3][431]	= settr(517,0,430,1,0,".(goto)", 0, 2, 0);
	T = trans[3][430] = settr(516,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(516,0,428,0,0,"DO", 0, 2, 0);
	trans[3][428]	= settr(514,0,430,136,0,"(((state[0]==4)&&(state[1]==2)))", 1, 2, 0);
	trans[3][429]	= settr(515,0,430,1,0,"goto accept_S455", 0, 2, 0);
	trans[3][432]	= settr(518,0,435,1,0,"break", 0, 2, 0);
	trans[3][436]	= settr(522,0,435,1,0,".(goto)", 0, 2, 0);
	T = trans[3][435] = settr(521,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(521,0,433,0,0,"DO", 0, 2, 0);
	trans[3][433]	= settr(519,0,435,137,0,"(((state[0]==4)&&(state[1]==10)))", 1, 2, 0);
	trans[3][434]	= settr(520,0,435,1,0,"goto accept_S462", 0, 2, 0);
	trans[3][437]	= settr(523,0,440,1,0,"break", 0, 2, 0);
	trans[3][441]	= settr(527,0,440,1,0,".(goto)", 0, 2, 0);
	T = trans[3][440] = settr(526,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(526,0,438,0,0,"DO", 0, 2, 0);
	trans[3][438]	= settr(524,0,440,138,0,"(((state[0]==3)&&(state[1]==9)))", 1, 2, 0);
	trans[3][439]	= settr(525,0,440,1,0,"goto accept_S478", 0, 2, 0);
	trans[3][442]	= settr(528,0,445,1,0,"break", 0, 2, 0);
	trans[3][446]	= settr(532,0,445,1,0,".(goto)", 0, 2, 0);
	T = trans[3][445] = settr(531,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(531,0,443,0,0,"DO", 0, 2, 0);
	trans[3][443]	= settr(529,0,445,139,0,"(((state[0]==3)&&(state[1]==8)))", 1, 2, 0);
	trans[3][444]	= settr(530,0,445,1,0,"goto accept_S489", 0, 2, 0);
	trans[3][447]	= settr(533,0,450,1,0,"break", 0, 2, 0);
	trans[3][451]	= settr(537,0,450,1,0,".(goto)", 0, 2, 0);
	T = trans[3][450] = settr(536,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(536,0,448,0,0,"DO", 0, 2, 0);
	trans[3][448]	= settr(534,0,450,140,0,"(((state[0]==3)&&(state[1]==7)))", 1, 2, 0);
	trans[3][449]	= settr(535,0,450,1,0,"goto accept_S496", 0, 2, 0);
	trans[3][452]	= settr(538,0,455,1,0,"break", 0, 2, 0);
	trans[3][456]	= settr(542,0,455,1,0,".(goto)", 0, 2, 0);
	T = trans[3][455] = settr(541,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(541,0,453,0,0,"DO", 0, 2, 0);
	trans[3][453]	= settr(539,0,455,141,0,"(((state[0]==3)&&(state[1]==6)))", 1, 2, 0);
	trans[3][454]	= settr(540,0,455,1,0,"goto accept_S503", 0, 2, 0);
	trans[3][457]	= settr(543,0,460,1,0,"break", 0, 2, 0);
	trans[3][461]	= settr(547,0,460,1,0,".(goto)", 0, 2, 0);
	T = trans[3][460] = settr(546,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(546,0,458,0,0,"DO", 0, 2, 0);
	trans[3][458]	= settr(544,0,460,142,0,"(((state[0]==3)&&(state[1]==5)))", 1, 2, 0);
	trans[3][459]	= settr(545,0,460,1,0,"goto accept_S510", 0, 2, 0);
	trans[3][462]	= settr(548,0,465,1,0,"break", 0, 2, 0);
	trans[3][466]	= settr(552,0,465,1,0,".(goto)", 0, 2, 0);
	T = trans[3][465] = settr(551,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(551,0,463,0,0,"DO", 0, 2, 0);
	trans[3][463]	= settr(549,0,465,143,0,"(((state[0]==3)&&(state[1]==4)))", 1, 2, 0);
	trans[3][464]	= settr(550,0,465,1,0,"goto accept_S517", 0, 2, 0);
	trans[3][467]	= settr(553,0,470,1,0,"break", 0, 2, 0);
	trans[3][471]	= settr(557,0,470,1,0,".(goto)", 0, 2, 0);
	T = trans[3][470] = settr(556,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(556,0,468,0,0,"DO", 0, 2, 0);
	trans[3][468]	= settr(554,0,470,144,0,"(((state[0]==3)&&(state[1]==3)))", 1, 2, 0);
	trans[3][469]	= settr(555,0,470,1,0,"goto accept_S524", 0, 2, 0);
	trans[3][472]	= settr(558,0,475,1,0,"break", 0, 2, 0);
	trans[3][476]	= settr(562,0,475,1,0,".(goto)", 0, 2, 0);
	T = trans[3][475] = settr(561,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(561,0,473,0,0,"DO", 0, 2, 0);
	trans[3][473]	= settr(559,0,475,145,0,"(((state[0]==3)&&(state[1]==2)))", 1, 2, 0);
	trans[3][474]	= settr(560,0,475,1,0,"goto accept_S531", 0, 2, 0);
	trans[3][477]	= settr(563,0,480,1,0,"break", 0, 2, 0);
	trans[3][481]	= settr(567,0,480,1,0,".(goto)", 0, 2, 0);
	T = trans[3][480] = settr(566,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(566,0,478,0,0,"DO", 0, 2, 0);
	trans[3][478]	= settr(564,0,480,146,0,"(((state[0]==3)&&(state[1]==10)))", 1, 2, 0);
	trans[3][479]	= settr(565,0,480,1,0,"goto accept_S538", 0, 2, 0);
	trans[3][482]	= settr(568,0,485,1,0,"break", 0, 2, 0);
	trans[3][486]	= settr(572,0,485,1,0,".(goto)", 0, 2, 0);
	T = trans[3][485] = settr(571,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(571,0,483,0,0,"DO", 0, 2, 0);
	trans[3][483]	= settr(569,0,485,147,0,"(((state[0]==2)&&(state[1]==9)))", 1, 2, 0);
	trans[3][484]	= settr(570,0,485,1,0,"goto accept_S554", 0, 2, 0);
	trans[3][487]	= settr(573,0,490,1,0,"break", 0, 2, 0);
	trans[3][491]	= settr(577,0,490,1,0,".(goto)", 0, 2, 0);
	T = trans[3][490] = settr(576,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(576,0,488,0,0,"DO", 0, 2, 0);
	trans[3][488]	= settr(574,0,490,148,0,"(((state[0]==2)&&(state[1]==8)))", 1, 2, 0);
	trans[3][489]	= settr(575,0,490,1,0,"goto accept_S565", 0, 2, 0);
	trans[3][492]	= settr(578,0,495,1,0,"break", 0, 2, 0);
	trans[3][496]	= settr(582,0,495,1,0,".(goto)", 0, 2, 0);
	T = trans[3][495] = settr(581,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(581,0,493,0,0,"DO", 0, 2, 0);
	trans[3][493]	= settr(579,0,495,149,0,"(((state[0]==2)&&(state[1]==7)))", 1, 2, 0);
	trans[3][494]	= settr(580,0,495,1,0,"goto accept_S572", 0, 2, 0);
	trans[3][497]	= settr(583,0,500,1,0,"break", 0, 2, 0);
	trans[3][501]	= settr(587,0,500,1,0,".(goto)", 0, 2, 0);
	T = trans[3][500] = settr(586,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(586,0,498,0,0,"DO", 0, 2, 0);
	trans[3][498]	= settr(584,0,500,150,0,"(((state[0]==2)&&(state[1]==6)))", 1, 2, 0);
	trans[3][499]	= settr(585,0,500,1,0,"goto accept_S579", 0, 2, 0);
	trans[3][502]	= settr(588,0,505,1,0,"break", 0, 2, 0);
	trans[3][506]	= settr(592,0,505,1,0,".(goto)", 0, 2, 0);
	T = trans[3][505] = settr(591,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(591,0,503,0,0,"DO", 0, 2, 0);
	trans[3][503]	= settr(589,0,505,151,0,"(((state[0]==2)&&(state[1]==5)))", 1, 2, 0);
	trans[3][504]	= settr(590,0,505,1,0,"goto accept_S586", 0, 2, 0);
	trans[3][507]	= settr(593,0,510,1,0,"break", 0, 2, 0);
	trans[3][511]	= settr(597,0,510,1,0,".(goto)", 0, 2, 0);
	T = trans[3][510] = settr(596,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(596,0,508,0,0,"DO", 0, 2, 0);
	trans[3][508]	= settr(594,0,510,152,0,"(((state[0]==2)&&(state[1]==4)))", 1, 2, 0);
	trans[3][509]	= settr(595,0,510,1,0,"goto accept_S593", 0, 2, 0);
	trans[3][512]	= settr(598,0,515,1,0,"break", 0, 2, 0);
	trans[3][516]	= settr(602,0,515,1,0,".(goto)", 0, 2, 0);
	T = trans[3][515] = settr(601,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(601,0,513,0,0,"DO", 0, 2, 0);
	trans[3][513]	= settr(599,0,515,153,0,"(((state[0]==2)&&(state[1]==3)))", 1, 2, 0);
	trans[3][514]	= settr(600,0,515,1,0,"goto accept_S600", 0, 2, 0);
	trans[3][517]	= settr(603,0,520,1,0,"break", 0, 2, 0);
	trans[3][521]	= settr(607,0,520,1,0,".(goto)", 0, 2, 0);
	T = trans[3][520] = settr(606,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(606,0,518,0,0,"DO", 0, 2, 0);
	trans[3][518]	= settr(604,0,520,154,0,"(((state[0]==2)&&(state[1]==2)))", 1, 2, 0);
	trans[3][519]	= settr(605,0,520,1,0,"goto accept_S607", 0, 2, 0);
	trans[3][522]	= settr(608,0,525,1,0,"break", 0, 2, 0);
	trans[3][526]	= settr(612,0,525,1,0,".(goto)", 0, 2, 0);
	T = trans[3][525] = settr(611,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(611,0,523,0,0,"DO", 0, 2, 0);
	trans[3][523]	= settr(609,0,525,155,0,"(((state[0]==2)&&(state[1]==10)))", 1, 2, 0);
	trans[3][524]	= settr(610,0,525,1,0,"goto accept_S614", 0, 2, 0);
	trans[3][527]	= settr(613,0,530,1,0,"break", 0, 2, 0);
	trans[3][531]	= settr(617,0,530,1,0,".(goto)", 0, 2, 0);
	T = trans[3][530] = settr(616,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(616,0,528,0,0,"DO", 0, 2, 0);
	trans[3][528]	= settr(614,0,530,156,0,"(((state[0]==10)&&(state[1]==9)))", 1, 2, 0);
	trans[3][529]	= settr(615,0,530,1,0,"goto accept_S630", 0, 2, 0);
	trans[3][532]	= settr(618,0,535,1,0,"break", 0, 2, 0);
	trans[3][536]	= settr(622,0,535,1,0,".(goto)", 0, 2, 0);
	T = trans[3][535] = settr(621,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(621,0,533,0,0,"DO", 0, 2, 0);
	trans[3][533]	= settr(619,0,535,157,0,"(((state[0]==10)&&(state[1]==8)))", 1, 2, 0);
	trans[3][534]	= settr(620,0,535,1,0,"goto accept_S641", 0, 2, 0);
	trans[3][537]	= settr(623,0,540,1,0,"break", 0, 2, 0);
	trans[3][541]	= settr(627,0,540,1,0,".(goto)", 0, 2, 0);
	T = trans[3][540] = settr(626,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(626,0,538,0,0,"DO", 0, 2, 0);
	trans[3][538]	= settr(624,0,540,158,0,"(((state[0]==10)&&(state[1]==7)))", 1, 2, 0);
	trans[3][539]	= settr(625,0,540,1,0,"goto accept_S648", 0, 2, 0);
	trans[3][542]	= settr(628,0,545,1,0,"break", 0, 2, 0);
	trans[3][546]	= settr(632,0,545,1,0,".(goto)", 0, 2, 0);
	T = trans[3][545] = settr(631,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(631,0,543,0,0,"DO", 0, 2, 0);
	trans[3][543]	= settr(629,0,545,159,0,"(((state[0]==10)&&(state[1]==6)))", 1, 2, 0);
	trans[3][544]	= settr(630,0,545,1,0,"goto accept_S655", 0, 2, 0);
	trans[3][547]	= settr(633,0,550,1,0,"break", 0, 2, 0);
	trans[3][551]	= settr(637,0,550,1,0,".(goto)", 0, 2, 0);
	T = trans[3][550] = settr(636,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(636,0,548,0,0,"DO", 0, 2, 0);
	trans[3][548]	= settr(634,0,550,160,0,"(((state[0]==10)&&(state[1]==5)))", 1, 2, 0);
	trans[3][549]	= settr(635,0,550,1,0,"goto accept_S662", 0, 2, 0);
	trans[3][552]	= settr(638,0,555,1,0,"break", 0, 2, 0);
	trans[3][556]	= settr(642,0,555,1,0,".(goto)", 0, 2, 0);
	T = trans[3][555] = settr(641,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(641,0,553,0,0,"DO", 0, 2, 0);
	trans[3][553]	= settr(639,0,555,161,0,"(((state[0]==10)&&(state[1]==4)))", 1, 2, 0);
	trans[3][554]	= settr(640,0,555,1,0,"goto accept_S669", 0, 2, 0);
	trans[3][557]	= settr(643,0,560,1,0,"break", 0, 2, 0);
	trans[3][561]	= settr(647,0,560,1,0,".(goto)", 0, 2, 0);
	T = trans[3][560] = settr(646,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(646,0,558,0,0,"DO", 0, 2, 0);
	trans[3][558]	= settr(644,0,560,162,0,"(((state[0]==10)&&(state[1]==3)))", 1, 2, 0);
	trans[3][559]	= settr(645,0,560,1,0,"goto accept_S676", 0, 2, 0);
	trans[3][562]	= settr(648,0,565,1,0,"break", 0, 2, 0);
	trans[3][566]	= settr(652,0,565,1,0,".(goto)", 0, 2, 0);
	T = trans[3][565] = settr(651,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(651,0,563,0,0,"DO", 0, 2, 0);
	trans[3][563]	= settr(649,0,565,163,0,"(((state[0]==10)&&(state[1]==2)))", 1, 2, 0);
	trans[3][564]	= settr(650,0,565,1,0,"goto accept_S683", 0, 2, 0);
	trans[3][567]	= settr(653,0,570,1,0,"break", 0, 2, 0);
	trans[3][571]	= settr(657,0,570,1,0,".(goto)", 0, 2, 0);
	T = trans[3][570] = settr(656,0,0,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(656,0,568,0,0,"DO", 0, 2, 0);
	trans[3][568]	= settr(654,0,570,164,0,"(((state[0]==10)&&(state[1]==10)))", 1, 2, 0);
	trans[3][569]	= settr(655,0,570,1,0,"goto accept_S690", 0, 2, 0);
	trans[3][572]	= settr(658,0,573,1,0,"break", 0, 2, 0);
	trans[3][573]	= settr(659,0,0,165,165,"-end-", 0, 3500, 0);

	/* proctype 2: :init: */

	trans[2] = (Trans **) emalloc(8*sizeof(Trans *));

	T = trans[ 2][6] = settr(85,2,0,0,0,"ATOMIC", 1, 2, 0);
	T->nxt	= settr(85,2,1,0,0,"ATOMIC", 1, 2, 0);
	trans[2][1]	= settr(80,2,3,166,166,"state[0] = 0", 1, 2, 0); /* m: 2 -> 0,3 */
	reached2[2] = 1;
	trans[2][2]	= settr(0,0,0,0,0,"state[1] = 0",0,0,0);
	trans[2][3]	= settr(82,2,4,167,167,"(run TCP(AtoN,NtoA,0))", 1, 2, 0);
	trans[2][4]	= settr(83,2,5,168,168,"(run TCP(BtoN,NtoB,1))", 1, 2, 0);
	trans[2][5]	= settr(84,0,7,169,169,"(run Network())", 1, 2, 0);
	trans[2][7]	= settr(86,0,0,170,170,"-end-", 0, 3500, 0);

	/* proctype 1: TCP */

	trans[1] = (Trans **) emalloc(69*sizeof(Trans *));

	trans[1][1]	= settr(12,0,5,171,171,"state[i] = 0", 1, 2, 0);
	T = trans[1][5] = settr(16,0,0,0,0,"IF", 0, 2, 0);
	T = T->nxt	= settr(16,0,2,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(16,0,3,0,0,"IF", 0, 2, 0);
	trans[1][2]	= settr(13,0,7,1,0,"goto LISTEN", 0, 2, 0);
	trans[1][6]	= settr(17,0,7,1,0,".(goto)", 0, 2, 0);
	trans[1][3]	= settr(14,0,16,172,172,"snd!SYN", 1, 7, 0);
	trans[1][4]	= settr(15,0,16,1,0,"goto SYN_SENT", 0, 2, 0);
	trans[1][7]	= settr(18,0,14,173,173,"state[i] = 1", 1, 2, 0);
	T = trans[1][14] = settr(25,0,0,0,0,"IF", 0, 2, 0);
	T = T->nxt	= settr(25,0,8,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(25,0,12,0,0,"IF", 0, 2, 0);
	trans[1][8]	= settr(19,0,9,174,174,"rcv?SYN", 1, 508, 0);
	trans[1][9]	= settr(20,0,10,175,175,"snd!SYN", 1, 7, 0);
	trans[1][10]	= settr(21,0,33,176,176,"snd!ACK", 1, 7, 0);
	trans[1][11]	= settr(22,0,33,1,0,"goto SYN_RECEIVED", 0, 2, 0);
	trans[1][15]	= settr(26,0,16,1,0,".(goto)", 0, 2, 0);
	trans[1][12]	= settr(23,0,1,177,0,"(timeout)", 1, 3000, 0);
	trans[1][13]	= settr(24,0,1,1,0,"goto CLOSED", 0, 2, 0);
	trans[1][16]	= settr(27,0,31,178,178,"state[i] = 2", 1, 2, 0);
	T = trans[1][31] = settr(42,0,0,0,0,"IF", 0, 2, 0);
	T = T->nxt	= settr(42,0,17,0,0,"IF", 0, 2, 0);
	T = T->nxt	= settr(42,0,25,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(42,0,29,0,0,"IF", 0, 2, 0);
	trans[1][17]	= settr(28,0,23,179,179,"rcv?SYN", 1, 508, 0);
	T = trans[1][23] = settr(34,0,0,0,0,"IF", 0, 2, 0);
	T = T->nxt	= settr(34,0,18,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(34,0,21,0,0,"IF", 0, 2, 0);
	trans[1][18]	= settr(29,0,19,180,180,"rcv?ACK", 1, 508, 0);
	trans[1][19]	= settr(30,0,36,181,181,"snd!ACK", 1, 7, 0);
	trans[1][20]	= settr(31,0,36,1,0,"goto ESTABLISHED", 0, 2, 0);
	trans[1][24]	= settr(35,0,33,1,0,".(goto)", 0, 2, 0);
	trans[1][21]	= settr(32,0,33,182,182,"snd!ACK", 1, 7, 0);
	trans[1][22]	= settr(33,0,33,1,0,"goto SYN_RECEIVED", 0, 2, 0);
	trans[1][32]	= settr(43,0,33,1,0,".(goto)", 0, 2, 0);
	trans[1][25]	= settr(36,0,26,183,183,"rcv?ACK", 1, 508, 0);
	trans[1][26]	= settr(37,0,27,184,184,"rcv?SYN", 1, 508, 0);
	trans[1][27]	= settr(38,0,36,185,185,"snd!ACK", 1, 7, 0);
	trans[1][28]	= settr(39,0,36,1,0,"goto ESTABLISHED", 0, 2, 0);
	trans[1][29]	= settr(40,0,1,186,0,"(timeout)", 1, 3000, 0);
	trans[1][30]	= settr(41,0,1,1,0,"goto CLOSED", 0, 2, 0);
	trans[1][33]	= settr(44,0,34,187,187,"state[i] = 3", 1, 2, 0);
	trans[1][34]	= settr(45,0,36,188,188,"rcv?ACK", 1, 508, 0);
	trans[1][35]	= settr(46,0,36,1,0,"goto ESTABLISHED", 0, 2, 0);
	trans[1][36]	= settr(47,0,42,189,189,"state[i] = 4", 1, 2, 0);
	T = trans[1][42] = settr(53,0,0,0,0,"IF", 0, 2, 0);
	T = T->nxt	= settr(53,0,37,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(53,0,39,0,0,"IF", 0, 2, 0);
	trans[1][37]	= settr(48,0,44,190,190,"snd!FIN", 1, 7, 0);
	trans[1][38]	= settr(49,0,44,1,0,"goto FIN_WAIT_1", 0, 2, 0);
	trans[1][43]	= settr(54,0,44,1,0,".(goto)", 0, 2, 0);
	trans[1][39]	= settr(50,0,40,191,191,"rcv?FIN", 1, 508, 0);
	trans[1][40]	= settr(51,0,52,192,192,"snd!ACK", 1, 7, 0);
	trans[1][41]	= settr(52,0,52,1,0,"goto CLOSE_WAIT", 0, 2, 0);
	trans[1][44]	= settr(55,0,50,193,193,"state[i] = 5", 1, 2, 0);
	T = trans[1][50] = settr(61,0,0,0,0,"IF", 0, 2, 0);
	T = T->nxt	= settr(61,0,45,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(61,0,48,0,0,"IF", 0, 2, 0);
	trans[1][45]	= settr(56,0,46,194,194,"rcv?FIN", 1, 508, 0);
	trans[1][46]	= settr(57,0,59,195,195,"snd!ACK", 1, 7, 0);
	trans[1][47]	= settr(58,0,59,1,0,"goto CLOSING", 0, 2, 0);
	trans[1][51]	= settr(62,0,52,1,0,".(goto)", 0, 2, 0);
	trans[1][48]	= settr(59,0,55,196,196,"rcv?ACK", 1, 508, 0);
	trans[1][49]	= settr(60,0,55,1,0,"goto FIN_WAIT_2", 0, 2, 0);
	trans[1][52]	= settr(63,0,53,197,197,"state[i] = 6", 1, 2, 0);
	trans[1][53]	= settr(64,0,62,198,198,"snd!FIN", 1, 7, 0);
	trans[1][54]	= settr(65,0,62,1,0,"goto LAST_ACK", 0, 2, 0);
	trans[1][55]	= settr(66,0,56,199,199,"state[i] = 7", 1, 2, 0);
	trans[1][56]	= settr(67,0,57,200,200,"rcv?FIN", 1, 508, 0);
	trans[1][57]	= settr(68,0,65,201,201,"snd!ACK", 1, 7, 0);
	trans[1][58]	= settr(69,0,65,1,0,"goto TIME_WAIT", 0, 2, 0);
	trans[1][59]	= settr(70,0,60,202,202,"state[i] = 8", 1, 2, 0);
	trans[1][60]	= settr(71,0,65,203,203,"rcv?ACK", 1, 508, 0);
	trans[1][61]	= settr(72,0,65,1,0,"goto TIME_WAIT", 0, 2, 0);
	trans[1][62]	= settr(73,0,63,204,204,"state[i] = 9", 1, 2, 0);
	trans[1][63]	= settr(74,0,1,205,205,"rcv?ACK", 1, 508, 0);
	trans[1][64]	= settr(75,0,1,1,0,"goto CLOSED", 0, 2, 0);
	trans[1][65]	= settr(76,0,1,206,206,"state[i] = 10", 1, 2, 0);
	trans[1][66]	= settr(77,0,1,1,0,"goto CLOSED", 0, 2, 0);
	trans[1][67]	= settr(0,0,0,0,0,"state[i] = -(1)",0,0,0);
	trans[1][68]	= settr(79,0,0,207,207,"-end-", 0, 3500, 0);

	/* proctype 0: Network */

	trans[0] = (Trans **) emalloc(13*sizeof(Trans *));

	trans[0][10]	= settr(9,0,9,1,0,".(goto)", 0, 2, 0);
	T = trans[0][9] = settr(8,0,0,0,0,"DO", 0, 2, 0);
	T = T->nxt	= settr(8,0,1,0,0,"DO", 0, 2, 0);
	    T->nxt	= settr(8,0,5,0,0,"DO", 0, 2, 0);
	trans[0][1]	= settr(0,0,3,208,208,"AtoN?msg", 1, 503, 0);
	T = trans[0][3] = settr(2,0,0,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(2,0,2,0,0,"IF", 0, 2, 0);
	trans[0][2]	= settr(1,0,9,209,209,"NtoB!msg", 1, 6, 0);
	trans[0][4]	= settr(3,0,9,1,0,".(goto)", 0, 2, 0);
	trans[0][5]	= settr(4,0,7,210,210,"BtoN?msg", 1, 505, 0);
	T = trans[0][7] = settr(6,0,0,0,0,"IF", 0, 2, 0);
	    T->nxt	= settr(6,0,6,0,0,"IF", 0, 2, 0);
	trans[0][6]	= settr(5,0,9,211,211,"NtoA!msg", 1, 4, 0);
	trans[0][8]	= settr(7,0,9,1,0,".(goto)", 0, 2, 0);
	trans[0][11]	= settr(10,0,12,1,0,"break", 0, 2, 0);
	trans[0][12]	= settr(11,0,0,212,212,"-end-", 0, 3500, 0);
	/* np_ demon: */
	trans[_NP_] = (Trans **) emalloc(3*sizeof(Trans *));
	T = trans[_NP_][0] = settr(9997,0,1,_T5,0,"(np_)", 1,2,0);
	    T->nxt	  = settr(9998,0,0,_T2,0,"(1)",   0,2,0);
	T = trans[_NP_][1] = settr(9999,0,1,_T5,0,"(np_)", 1,2,0);
}

Trans *
settr(	int t_id, int a, int b, int c, int d,
	char *t, int g, int tpe0, int tpe1)
{	Trans *tmp = (Trans *) emalloc(sizeof(Trans));

	tmp->atom  = a&(6|32);	/* only (2|8|32) have meaning */
	if (!g) tmp->atom |= 8;	/* no global references */
	tmp->st    = b;
	tmp->tpe[0] = tpe0;
	tmp->tpe[1] = tpe1;
	tmp->tp    = t;
	tmp->t_id  = t_id;
	tmp->forw  = c;
	tmp->back  = d;
	return tmp;
}

Trans *
cpytr(Trans *a)
{	Trans *tmp = (Trans *) emalloc(sizeof(Trans));

	int i;
	tmp->atom  = a->atom;
	tmp->st    = a->st;
#ifdef HAS_UNLESS
	tmp->e_trans = a->e_trans;
	for (i = 0; i < HAS_UNLESS; i++)
		tmp->escp[i] = a->escp[i];
#endif
	tmp->tpe[0] = a->tpe[0];
	tmp->tpe[1] = a->tpe[1];
	for (i = 0; i < 6; i++)
	{	tmp->qu[i] = a->qu[i];
		tmp->ty[i] = a->ty[i];
	}
	tmp->tp    = (char *) emalloc(strlen(a->tp)+1);
	strcpy(tmp->tp, a->tp);
	tmp->t_id  = a->t_id;
	tmp->forw  = a->forw;
	tmp->back  = a->back;
	return tmp;
}

#ifndef NOREDUCE
int
srinc_set(int n)
{	if (n <= 2) return LOCAL;
	if (n <= 2+  DELTA) return Q_FULL_F; /* 's' or nfull  */
	if (n <= 2+2*DELTA) return Q_EMPT_F; /* 'r' or nempty */
	if (n <= 2+3*DELTA) return Q_EMPT_T; /* empty */
	if (n <= 2+4*DELTA) return Q_FULL_T; /* full  */
	if (n ==   5*DELTA) return GLOBAL;
	if (n ==   6*DELTA) return TIMEOUT_F;
	if (n ==   7*DELTA) return ALPHA_F;
	Uerror("cannot happen srinc_class");
	return BAD;
}
int
srunc(int n, int m)
{	switch(m) {
	case Q_FULL_F: return n-2;
	case Q_EMPT_F: return n-2-DELTA;
	case Q_EMPT_T: return n-2-2*DELTA;
	case Q_FULL_T: return n-2-3*DELTA;
	case ALPHA_F:
	case TIMEOUT_F: return 257; /* non-zero, and > MAXQ */
	}
	Uerror("cannot happen srunc");
	return 0;
}
#endif
int cnt;
#ifdef HAS_UNLESS
int
isthere(Trans *a, int b)
{	Trans *t;
	for (t = a; t; t = t->nxt)
		if (t->t_id == b)
			return 1;
	return 0;
}
#endif
#ifndef NOREDUCE
int
mark_safety(Trans *t) /* for conditional safety */
{	int g = 0, i, j, k;

	if (!t) return 0;
	if (t->qu[0])
		return (t->qu[1])?2:1;	/* marked */

	for (i = 0; i < 2; i++)
	{	j = srinc_set(t->tpe[i]);
		if (j >= GLOBAL && j != ALPHA_F)
			return -1;
		if (j != LOCAL)
		{	k = srunc(t->tpe[i], j);
			if (g == 0
			||  t->qu[0] != k
			||  t->ty[0] != j)
			{	t->qu[g] = k;
				t->ty[g] = j;
				g++;
	}	}	}
	return g;
}
#endif
void
retrans(int n, int m, int is, short srcln[], uchar reach[], uchar lpstate[])
	/* process n, with m states, is=initial state */
{	Trans *T0, *T1, *T2, *T3;
	Trans *T4, *T5; /* t_reverse or has_unless */
	int i;
#if defined(HAS_UNLESS) || !defined(NOREDUCE)
	int k;
#endif
#ifndef NOREDUCE
	int g, h, j, aa;
#endif
#ifdef HAS_UNLESS
	int p;
#endif
	if (state_tables >= 4)
	{	printf("STEP 1 %s\n", 
			procname[n]);
		for (i = 1; i < m; i++)
		for (T0 = trans[n][i]; T0; T0 = T0->nxt)
			crack(n, i, T0, srcln);
		return;
	}
	do {
		for (i = 1, cnt = 0; i < m; i++)
		{	T2 = trans[n][i];
			T1 = T2?T2->nxt:(Trans *)0;
/* prescan: */		for (T0 = T1; T0; T0 = T0->nxt)
/* choice in choice */	{	if (T0->st && trans[n][T0->st]
				&&  trans[n][T0->st]->nxt)
					break;
			}
#if 0
		if (T0)
		printf("\tstate %d / %d: choice in choice\n",
		i, T0->st);
#endif
			if (T0)
			for (T0 = T1; T0; T0 = T0->nxt)
			{	T3 = trans[n][T0->st];
				if (!T3->nxt)
				{	T2->nxt = cpytr(T0);
					T2 = T2->nxt;
					imed(T2, T0->st, n, i);
					continue;
				}
				do {	T3 = T3->nxt;
					T2->nxt = cpytr(T3);
					T2 = T2->nxt;
					imed(T2, T0->st, n, i);
				} while (T3->nxt);
				cnt++;
			}
		}
	} while (cnt);
	if (state_tables >= 3)
	{	printf("STEP 2 %s\n", 
			procname[n]);
		for (i = 1; i < m; i++)
		for (T0 = trans[n][i]; T0; T0 = T0->nxt)
			crack(n, i, T0, srcln);
		return;
	}
	for (i = 1; i < m; i++)
	{	if (trans[n][i] && trans[n][i]->nxt) /* optimize */
		{	T1 = trans[n][i]->nxt;
#if 0
			printf("\t\tpull %d (%d) to %d\n",
			T1->st, T1->forw, i);
#endif
			srcln[i] = srcln[T1->st];	/* Oyvind Teig, 5.2.0 */

			if (!trans[n][T1->st]) continue;
			T0 = cpytr(trans[n][T1->st]);
			trans[n][i] = T0;
			reach[T1->st] = 1;
			imed(T0, T1->st, n, i);
			for (T1 = T1->nxt; T1; T1 = T1->nxt)
			{
#if 0
			printf("\t\tpull %d (%d) to %d\n",
				T1->st, T1->forw, i);
#endif
		/*		srcln[i] = srcln[T1->st];  gh: not useful */
				if (!trans[n][T1->st]) continue;
				T0->nxt = cpytr(trans[n][T1->st]);
				T0 = T0->nxt;
				reach[T1->st] = 1;
				imed(T0, T1->st, n, i);
	}	}	}
	if (state_tables >= 2)
	{	printf("STEP 3 %s\n", 
			procname[n]);
		for (i = 1; i < m; i++)
		for (T0 = trans[n][i]; T0; T0 = T0->nxt)
			crack(n, i, T0, srcln);
		return;
	}
#ifdef HAS_UNLESS
	for (i = 1; i < m; i++)
	{	if (!trans[n][i]) continue;
		/* check for each state i if an
		 * escape to some state p is defined
		 * if so, copy and mark p's transitions
		 * and prepend them to the transition-
		 * list of state i
		 */
	 if (!like_java) /* the default */
	 {	for (T0 = trans[n][i]; T0; T0 = T0->nxt)
		for (k = HAS_UNLESS-1; k >= 0; k--)
		{	if (p = T0->escp[k])
			for (T1 = trans[n][p]; T1; T1 = T1->nxt)
			{	if (isthere(trans[n][i], T1->t_id))
					continue;
				T2 = cpytr(T1);
				T2->e_trans = p;
				T2->nxt = trans[n][i];
				trans[n][i] = T2;
		}	}
	 } else /* outermost unless checked first */
	 {	T4 = T3 = (Trans *) 0;
		for (T0 = trans[n][i]; T0; T0 = T0->nxt)
		for (k = HAS_UNLESS-1; k >= 0; k--)
		{	if (p = T0->escp[k])
			for (T1 = trans[n][p]; T1; T1 = T1->nxt)
			{	if (isthere(trans[n][i], T1->t_id))
					continue;
				T2 = cpytr(T1);
				T2->nxt = (Trans *) 0;
				T2->e_trans = p;
				if (T3)	T3->nxt = T2;
				else	T4 = T2;
				T3 = T2;
		}	}
		if (T4)
		{	T3->nxt = trans[n][i];
			trans[n][i] = T4;
		}
	 }
	}
#endif
#ifndef NOREDUCE
	for (i = 1; i < m; i++)
	{	if (a_cycles)
		{ /* moves through these states are visible */
	#if PROG_LAB>0 && defined(HAS_NP)
			if (progstate[n][i])
				goto degrade;
			for (T1 = trans[n][i]; T1; T1 = T1->nxt)
				if (progstate[n][T1->st])
					goto degrade;
	#endif
			if (accpstate[n][i] || visstate[n][i])
				goto degrade;
			for (T1 = trans[n][i]; T1; T1 = T1->nxt)
				if (accpstate[n][T1->st])
					goto degrade;
		}
		T1 = trans[n][i];
		if (!T1) continue;
		g = mark_safety(T1);	/* V3.3.1 */
		if (g < 0) goto degrade; /* global */
		/* check if mixing of guards preserves reduction */
		if (T1->nxt)
		{	k = 0;
			for (T0 = T1; T0; T0 = T0->nxt)
			{	if (!(T0->atom&8))
					goto degrade;
				for (aa = 0; aa < 2; aa++)
				{	j = srinc_set(T0->tpe[aa]);
					if (j >= GLOBAL && j != ALPHA_F)
						goto degrade;
					if (T0->tpe[aa]
					&&  T0->tpe[aa]
					!=  T1->tpe[0])
						k = 1;
			}	}
			/* g = 0;	V3.3.1 */
			if (k)	/* non-uniform selection */
			for (T0 = T1; T0; T0 = T0->nxt)
			for (aa = 0; aa < 2; aa++)
			{	j = srinc_set(T0->tpe[aa]);
				if (j != LOCAL)
				{	k = srunc(T0->tpe[aa], j);
					for (h = 0; h < 6; h++)
						if (T1->qu[h] == k
						&&  T1->ty[h] == j)
							break;
					if (h >= 6)
					{	T1->qu[g%6] = k;
						T1->ty[g%6] = j;
						g++;
			}	}	}
			if (g > 6)
			{	T1->qu[0] = 0;	/* turn it off */
				printf("pan: warning, line %d, ",
					srcln[i]);
			 	printf("too many stmnt types (%d)",
					g);
			  	printf(" in selection\n");
			  goto degrade;
			}
		}
		/* mark all options global if >=1 is global */
		for (T1 = trans[n][i]; T1; T1 = T1->nxt)
			if (!(T1->atom&8)) break;
		if (T1)
degrade:	for (T1 = trans[n][i]; T1; T1 = T1->nxt)
			T1->atom &= ~8;	/* mark as unsafe */
		/* can only mix 'r's or 's's if on same chan */
		/* and not mixed with other local operations */
		T1 = trans[n][i];
		if (!T1 || T1->qu[0]) continue;
		j = T1->tpe[0];
		if (T1->nxt && T1->atom&8)
		{ if (j == 5*DELTA)
		  {	printf("warning: line %d ", srcln[i]);
			printf("mixed condition ");
			printf("(defeats reduction)\n");
			goto degrade;
		  }
		  for (T0 = T1; T0; T0 = T0->nxt)
		  for (aa = 0; aa < 2; aa++)
		  if  (T0->tpe[aa] && T0->tpe[aa] != j)
		  {	printf("warning: line %d ", srcln[i]);
			printf("[%d-%d] mixed %stion ",
				T0->tpe[aa], j, 
				(j==5*DELTA)?"condi":"selec");
			printf("(defeats reduction)\n");
			printf("	'%s' <-> '%s'\n",
				T1->tp, T0->tp);
			goto degrade;
		} }
	}
#endif
	for (i = 1; i < m; i++)
	{	T2 = trans[n][i];
		if (!T2
		||  T2->nxt
		||  strncmp(T2->tp, ".(goto)", 7)
		||  !stopstate[n][i])
			continue;
		stopstate[n][T2->st] = 1;
	}
	if (state_tables && !verbose)
	{	if (dodot)
		{	char buf[256], *q = buf, *p = procname[n];
			while (*p != '\0')
			{	if (*p != ':')
				{	*q++ = *p;
				}
				p++;
			}
			*q = '\0';
			printf("digraph ");
			switch (Btypes[n]) {
			case I_PROC:  printf("init {\n"); break;
			case N_CLAIM: printf("claim_%s {\n", buf); break;
			case E_TRACE: printf("notrace {\n"); break;
			case N_TRACE: printf("trace {\n"); break;
			default:      printf("p_%s {\n", buf); break;
			}
			printf("size=\"8,10\";\n");
			printf("  GT [shape=box,style=dotted,label=\"%s\"];\n", buf);
			printf("  GT -> S%d;\n", is);
		} else
		{	switch (Btypes[n]) {
			case I_PROC:  printf("init\n"); break;
			case N_CLAIM: printf("claim %s\n", procname[n]); break;
			case E_TRACE: printf("notrace assertion\n"); break;
			case N_TRACE: printf("trace assertion\n"); break;
			default:      printf("proctype %s\n", procname[n]); break;
		}	}
		for (i = 1; i < m; i++)
		{	reach[i] = 1;
		}
		tagtable(n, m, is, srcln, reach);
		if (dodot) printf("}\n");
	} else
	for (i = 1; i < m; i++)
	{	int nrelse;
		if (Btypes[n] != N_CLAIM)
		{	for (T0 = trans[n][i]; T0; T0 = T0->nxt)
			{	if (T0->st == i
				&& strcmp(T0->tp, "(1)") == 0)
				{	printf("error: proctype '%s' ",
						procname[n]);
		  			printf("line %d, state %d: has un",
						srcln[i], i);
					printf("conditional self-loop\n"); if(0)
					pan_exit(1);
		}	}	}
		nrelse = 0;
		for (T0 = trans[n][i]; T0; T0 = T0->nxt)
		{	if (strcmp(T0->tp, "else") == 0)
				nrelse++;
		}
		if (nrelse > 1)
		{	printf("error: proctype '%s' state",
				procname[n]);
		  	printf(" %d, inherits %d", i, nrelse);
		  	printf(" 'else' stmnts\n");
			pan_exit(1);
	}	}
#if !defined(LOOPSTATE) && !defined(BFS_PAR)
	if (state_tables)
#endif
	do_dfs(n, m, is, srcln, reach, lpstate);

	if (!t_reverse)
	{	return;
	}
	/* process n, with m states, is=initial state -- reverse list */
	if (!state_tables && Btypes[n] != N_CLAIM)
	{	for (i = 1; i < m; i++)
		{	Trans *Tx = (Trans *) 0; /* list of escapes */
			Trans *Ty = (Trans *) 0; /* its tail element */
			T1 = (Trans *) 0; /* reversed list */
			T2 = (Trans *) 0; /* its tail */
			T3 = (Trans *) 0; /* remembers possible 'else' */

			/* find unless-escapes, they should go first */
			T4 = T5 = T0 = trans[n][i];
	#ifdef HAS_UNLESS
			while (T4 && T4->e_trans) /* escapes are first in orig list */
			{	T5 = T4;	  /* remember predecessor */
				T4 = T4->nxt;
			}
	#endif
			/* T4 points to first non-escape, T5 to its parent, T0 to original list */
			if (T4 != T0)		 /* there was at least one escape */
			{	T3 = T5->nxt;		 /* start of non-escapes */
				T5->nxt = (Trans *) 0;	 /* separate */
				Tx = T0;		 /* start of the escapes */
				Ty = T5;		 /* its tail */
				T0 = T3;		 /* the rest, to be reversed */
			}
			/* T0 points to first non-escape, Tx to the list of escapes, Ty to its tail */

			/* first tail-add non-escape transitions, reversed */
			T3 = (Trans *) 0;
			for (T5 = T0; T5; T5 = T4)
			{	T4 = T5->nxt;
	#ifdef HAS_UNLESS
				if (T5->e_trans)
				{	printf("error: cannot happen!\n");
					continue;
				}
	#endif
				if (strcmp(T5->tp, "else") == 0)
				{	T3 = T5;
					T5->nxt = (Trans *) 0;
				} else
				{	T5->nxt = T1;
					if (!T1) { T2 = T5; }
					T1 = T5;
			}	}
			/* T3 points to a possible else, which is removed from the list */
			/* T1 points to the reversed list so far (without escapes) */
			/* T2 points to the tail element -- where the else should go */
			if (T2 && T3)
			{	T2->nxt = T3;	/* add else */
			} else
			{	if (T3) /* there was an else, but there's no tail */
				{	if (!T1)	/* and no reversed list */
					{	T1 = T3; /* odd, but possible */
					} else		/* even stranger */
					{	T1->nxt = T3;
			}	}	}

			/* add in the escapes, to that they appear at the front */
			if (Tx && Ty) { Ty->nxt = T1; T1 = Tx; }

			trans[n][i] = T1;
			/* reversed, with escapes first and else last */
	}	}
	if (state_tables && verbose)
	{	printf("FINAL proctype %s\n", 
			procname[n]);
		for (i = 1; i < m; i++)
		for (T0 = trans[n][i]; T0; T0 = T0->nxt)
			crack(n, i, T0, srcln);
	}
}
void
imed(Trans *T, int v, int n, int j)	/* set intermediate state */
{	progstate[n][T->st] |= progstate[n][v];
	accpstate[n][T->st] |= accpstate[n][v];
	stopstate[n][T->st] |= stopstate[n][v];
	mapstate[n][j] = T->st;
}
void
tagtable(int n, int m, int is, short srcln[], uchar reach[])
{	Trans *z;

	if (is >= m || !trans[n][is]
	||  is <= 0 || reach[is] == 0)
		return;
	reach[is] = 0;
	if (state_tables)
	for (z = trans[n][is]; z; z = z->nxt)
	{	if (dodot)
			dot_crack(n, is, z);
		else
			crack(n, is, z, srcln);
	}

	for (z = trans[n][is]; z; z = z->nxt)
	{
#ifdef HAS_UNLESS
		int i, j;
#endif
		tagtable(n, m, z->st, srcln, reach);
#ifdef HAS_UNLESS
		for (i = 0; i < HAS_UNLESS; i++)
		{	j = trans[n][is]->escp[i];
			if (!j) break;
			tagtable(n, m, j, srcln, reach);
		}
#endif
	}
}

extern Trans *t_id_lkup[];

void
dfs_table(int n, int m, int is, short srcln[], uchar reach[], uchar lpstate[])
{	Trans *z;

	if (is >= m || is <= 0 || !trans[n][is])
		return;
	if ((reach[is] & (4|8|16)) != 0)
	{	if ((reach[is] & (8|16)) == 16)	/* on stack, not yet recorded */
		{	lpstate[is] = 1;
			reach[is] |= 8; /* recorded */
			if (state_tables && verbose)
			{	printf("state %d line %d is a loopstate\n", is, srcln[is]);
		}	}
		return;
	}
	reach[is] |= (4|16);	/* visited | onstack */
	for (z = trans[n][is]; z; z = z->nxt)
	{	t_id_lkup[z->t_id] = z;
#ifdef HAS_UNLESS
		int i, j;
#endif
		dfs_table(n, m, z->st, srcln, reach, lpstate);
#ifdef HAS_UNLESS
		for (i = 0; i < HAS_UNLESS; i++)
		{	j = trans[n][is]->escp[i];
			if (!j) break;
			dfs_table(n, m, j, srcln, reach, lpstate);
		}
#endif
	}
	reach[is] &= ~16; /* no longer on stack */
}
void
do_dfs(int n, int m, int is, short srcln[], uchar reach[], uchar lpstate[])
{	int i;
	dfs_table(n, m, is, srcln, reach, lpstate);
	for (i = 0; i < m; i++)
		reach[i] &= ~(4|8|16);
}
void
crack(int n, int j, Trans *z, short srcln[])
{	int i;

	if (!z) return;
	printf("	state %3d -(tr %3d)-> state %3d  ",
		j, z->forw, z->st);
	printf("[id %3d tp %3d", z->t_id, z->tpe[0]);
	if (z->tpe[1]) printf(",%d", z->tpe[1]);
#ifdef HAS_UNLESS
	if (z->e_trans)
		printf(" org %3d", z->e_trans);
	else if (state_tables >= 2)
	for (i = 0; i < HAS_UNLESS; i++)
	{	if (!z->escp[i]) break;
		printf(" esc %d", z->escp[i]);
	}
#endif
	printf("]");
	printf(" [%s%s%s%s%s] %s:%d => ",
		z->atom&6?"A":z->atom&32?"D":"-",
		accpstate[n][j]?"a" :"-",
		stopstate[n][j]?"e" : "-",
		progstate[n][j]?"p" : "-",
		z->atom & 8 ?"L":"G",
		PanSource, srcln[j]);
	for (i = 0; z->tp[i]; i++)
		if (z->tp[i] == '\n')
			printf("\\n");
		else
			putchar(z->tp[i]);
	if (verbose && z->qu[0])
	{	printf("\t[");
		for (i = 0; i < 6; i++)
			if (z->qu[i])
				printf("(%d,%d)",
				z->qu[i], z->ty[i]);
		printf("]");
	}
	printf("\n");
	fflush(stdout);
}
/* spin -a m.pml; cc -o pan pan.c; ./pan -D | dot -Tps > foo.ps; ps2pdf foo.ps */
void
dot_crack(int n, int j, Trans *z)
{	int i;

	if (!z) return;
	printf("	S%d -> S%d  [color=black", j, z->st);

	if (z->atom&6) printf(",style=dashed");
	else if (z->atom&32) printf(",style=dotted");
	else if (z->atom&8) printf(",style=solid");
	else printf(",style=bold");

	printf(",label=\"");
	for (i = 0; z->tp[i]; i++)
	{	if (z->tp[i] == '\\'
		&&  z->tp[i+1] == 'n')
		{	i++; printf(" ");
		} else
		{	putchar(z->tp[i]);
	}	}
	printf("\"];\n");
	if (accpstate[n][j]) printf("  S%d [color=red,style=bold];\n", j);
	else if (progstate[n][j]) printf("  S%d [color=green,style=bold];\n", j);
	if (stopstate[n][j]) printf("  S%d [color=blue,style=bold,shape=box];\n", j);
}

#ifdef VAR_RANGES
#define BYTESIZE	32	/* 2^8 : 2^3 = 256:8 = 32 */

typedef struct Vr_Ptr {
	char	*nm;
	uchar	vals[BYTESIZE];
	struct Vr_Ptr *nxt;
} Vr_Ptr;
Vr_Ptr *ranges = (Vr_Ptr *) 0;

void
logval(char *s, int v)
{	Vr_Ptr *tmp;

	if (v<0 || v > 255) return;
	for (tmp = ranges; tmp; tmp = tmp->nxt)
		if (!strcmp(tmp->nm, s))
			goto found;
	tmp = (Vr_Ptr *) emalloc(sizeof(Vr_Ptr));
	tmp->nxt = ranges;
	ranges = tmp;
	tmp->nm = s;
found:
	tmp->vals[(v)/8] |= 1<<((v)%8);
}

void
dumpval(uchar X[], int range)
{	int w, x, i, j = -1;

	for (w = i = 0; w < range; w++)
	for (x = 0; x < 8; x++, i++)
	{
from:		if ((X[w] & (1<<x)))
		{	printf("%d", i);
			j = i;
			goto upto;
	}	}
	return;
	for (w = 0; w < range; w++)
	for (x = 0; x < 8; x++, i++)
	{
upto:		if (!(X[w] & (1<<x)))
		{	if (i-1 == j)
				printf(", ");
			else
				printf("-%d, ", i-1);
			goto from;
	}	}
	if (j >= 0 && j != 255)
		printf("-255");
}

void
dumpranges(void)
{	Vr_Ptr *tmp;
	printf("\nValues assigned within ");
	printf("interval [0..255]:\n");
	for (tmp = ranges; tmp; tmp = tmp->nxt)
	{	printf("\t%s\t: ", tmp->nm);
		dumpval(tmp->vals, BYTESIZE);
		printf("\n");
	}
}
#endif
