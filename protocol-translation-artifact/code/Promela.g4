grammar Promela;

// ==================== Lexer Rules ====================

// 预处理指令
HASH: '#';
DEFINE: 'define';

// 关键字
ACTIVE: 'active';
ASSERT: 'assert';
ATOMIC: 'atomic';
BIT: 'bit';
BOOL: 'bool';
BREAK: 'break';
BYTE: 'byte';
CHAN: 'chan';
D_STEP: 'd_step';
DO: 'do';
ELSE: 'else';
EVAL: 'eval';
FALSE: 'false';
FOR: 'for';
GOTO: 'goto';
IF: 'if';
INLINE: 'inline';
INIT: 'init';
INT: 'int';
MTYPE: 'mtype';
PID: 'pid';
PRINTM: 'printm';
PRINTF: 'printf';
PROCTYPE: 'proctype';
PROVIDED: 'provided';
PRIORITY: 'priority';
OF: 'of';
RUN: 'run';
SELECT: 'select';
SHORT: 'short';
SKIP_KW: 'skip';
TRUE: 'true';
TYPEDEF: 'typedef';
UNSIGNED: 'unsigned';
UNLESS: 'unless';
XR: 'xr';
XS: 'xs';
FI: 'fi';
OD: 'od';


// 内置标识符
UNDERSCORE_PID: '_pid';
UNDERSCORE_NR_PR: '_nr_pr';
UNDERSCORE_LAST: '_last';
TIMEOUT: 'timeout';
NP_UNDERSCORE: 'np_';
LEN: 'len';
EMPTY: 'empty';
NEMPTY: 'nempty';
FULL: 'full';
NFULL: 'nfull';
ENABLED: 'enabled';
PC_VALUE: 'pc_value';

// 语句分隔符和终结符
SEMI: ';';
COLON: ':';
COMMA: ',';
DOT: '.';
DOUBLE_DOT: '..';
LPAREN: '(';
RPAREN: ')';
LBRACE: '{';
RBRACE: '}';
LBRACKET: '[';
RBRACKET: ']';
LT: '<';
GT: '>';

// 多字符操作符
SORTED_SEND: '!!';
RANDOM_RECV: '??';
INCR: '++';
DECR: '--';
LSHIFT: '<<';
RSHIFT: '>>';
LE: '<=';
GE: '>=';
EQEQ: '==';
NE: '!=';
AND: '&&';
OR: '||';
ARROW: '->';
COLONS: '::';

// 单字符操作符
EXCLAM: '!';
QUESTION: '?';
ASSIGN: '=';
PLUS: '+';
MINUS: '-';
ASTERISK: '*';
SLASH: '/';
PERCENT: '%';
AMPERSAND: '&';
CARET: '^';
PIPE: '|';
TILDE: '~';

// 基本 tokens
NUMBER: [0-9]+;
ID: [a-zA-Z_][a-zA-Z0-9_]*;
STRING: '"' (~["\\\r\n] | '\\' .)* '"';

// 跳过
COMMENT: '/*' .*? '*/' -> skip;
LINE_COMMENT: '//' ~[\r\n]* -> skip;
WS: [ \t\r\n]+ -> skip;

// ==================== Parser Rules ====================

spec: module* EOF;

module: mtypeDecl
      | chanDecl
      | varDecl
      | typedefDecl
      | proctype
      | init
      | inlineDecl
      | defineDecl
      ;

// Preprocessor define
defineDecl: HASH DEFINE ID defineBody;
defineBody: expr;

// Mtype declaration
mtypeDecl: MTYPE (ASSIGN LBRACE ID (COMMA ID)* RBRACE)? SEMI?;

// Channel declaration
chanDecl: CHAN ID (ASSIGN LBRACKET expr RBRACKET OF LBRACE typename (COMMA typename)* RBRACE)? SEMI?;

// Variable declaration
varDecl: typename varItem (COMMA varItem)* SEMI?;

varItem: ID (LBRACKET expr RBRACKET)? (ASSIGN expr)?;

// Type names
typename: BIT | BOOL | BYTE | SHORT | INT | MTYPE | CHAN | PID | UNSIGNED;

// Typedef
typedefDecl: TYPEDEF ID LBRACE varDecl+ RBRACE SEMI?;

// Process type declaration
proctype: (ACTIVE (LBRACKET expr RBRACKET)?)? PROCTYPE ID LPAREN paramList? RPAREN
          (PRIORITY expr)? (PROVIDED LPAREN expr RPAREN)?
          LBRACE sequence RBRACE;

paramList: paramGroup (SEMI paramGroup)*;
paramGroup: typename ID (COMMA ID)*;

// Init process
init: INIT (PRIORITY expr)? LBRACE sequence RBRACE;

// Inline declaration
inlineDecl: INLINE ID LPAREN (ID (COMMA ID)*)? RPAREN LBRACE sequence RBRACE;

// Sequence
sequence: step*;

// Step
step: varDecl
    | xrxsDecl
    | stmt (UNLESS stmt)? (SEMI | ARROW)?
    | ID COLON                                    // 标签
    ;

// xr/xs exclusive channel declarations
xrxsDecl: (XR | XS) ID (COMMA ID)* SEMI?;

// Statement
stmt: SKIP_KW                                                 # skipStmt
    | BREAK                                                   # breakStmt
    | GOTO ID                                                 # gotoStmt
    | ID COLON stmt                                           # labeledStmt
    | IF optionList FI                                        # ifStmt
    | DO optionList OD                                        # doStmt
    | ATOMIC LBRACE sequence RBRACE                           # atomicStmt
    | D_STEP LBRACE sequence RBRACE                           # dstepStmt
    | LBRACE sequence RBRACE                                  # blockStmt
    | ASSERT LPAREN expr RPAREN                               # assertStmt
    | PRINTF LPAREN STRING (COMMA expr)* RPAREN               # printfStmt
    | PRINTM LPAREN expr RPAREN                               # printmStmt
    | sendStmt                                                # sendStatement
    | receiveStmt                                             # receiveStatement
    | RUN ID LPAREN argList? RPAREN                           # runStmt
    | ID LPAREN argList? RPAREN                               # callStmt
    | assignment                                              # assignStatement
    | expr                                                    # exprStmt
    | SELECT LPAREN ID COLON expr DOUBLE_DOT expr RPAREN      # selectStmt
    | FOR LPAREN ID COLON expr DOUBLE_DOT expr RPAREN LBRACE sequence RBRACE # forStmt
    ;

// Send statement
sendStmt: varRef EXCLAM argList                                    # normalSend
        | varRef SORTED_SEND argList                               # sortedSend
        ;

// Receive statement
receiveStmt: varRef QUESTION recvArgs                             # normalRecv
           | varRef RANDOM_RECV recvArgs                          # randomRecv
           | varRef QUESTION LT recvArgs GT                        # pollRecv
           | varRef RANDOM_RECV LT recvArgs GT                     # randomPollRecv
           ;

recvArgs: recvArg (COMMA recvArg)*;
recvArg: EVAL LPAREN expr RPAREN | expr;

assignment: varRef ASSIGN expr                                     # assignExpr
          | varRef INCR                                            # incrExpr
          | varRef DECR                                            # decrExpr
          ;

varRef: ID (LBRACKET expr RBRACKET)? (DOT ID (LBRACKET expr RBRACKET)?)*;

argList: expr (COMMA expr)*;

// Option list
optionList: option+;

option: COLONS sequence                                           # optionNormal
      | COLONS ELSE (ARROW | SEMI)? sequence                      # optionElse
      ;

// ==================== Expressions ====================

expr: LPAREN expr RPAREN                                         # parenExpr
    | varRef                                                     # varRefExpr
    | NUMBER                                                     # numberExpr
    | TRUE                                                       # trueExpr
    | FALSE                                                      # falseExpr
    | STRING                                                     # stringExpr
    | UNDERSCORE_PID                                             # pidExpr
    | UNDERSCORE_NR_PR                                           # nrPrExpr
    | UNDERSCORE_LAST                                            # lastExpr
    | TIMEOUT                                                    # timeoutExpr
    | NP_UNDERSCORE                                              # npExpr
    | LEN LPAREN varRef RPAREN                                   # lenExpr
    | EMPTY LPAREN varRef RPAREN                                 # emptyExpr
    | NEMPTY LPAREN varRef RPAREN                                # nemptyExpr
    | FULL LPAREN varRef RPAREN                                  # fullExpr
    | NFULL LPAREN varRef RPAREN                                 # nfullExpr
    | ENABLED LPAREN expr RPAREN                                 # enabledExpr
    | PC_VALUE LPAREN expr RPAREN                                # pcValueExpr
    | RUN ID LPAREN argList? RPAREN                              # runExpr
    | EXCLAM expr                                                # notExpr
    | TILDE expr                                                 # bitwiseNotExpr
    | MINUS expr                                                 # unaryMinusExpr
    | PLUS expr                                                  # unaryPlusExpr
    | expr (ASTERISK | SLASH | PERCENT) expr                     # mulDivModExpr
    | expr (PLUS | MINUS) expr                                   # addSubExpr
    | expr (LSHIFT | RSHIFT) expr                                # shiftExpr
    | expr (LT | LE | GT | GE) expr                              # relationalExpr
    | expr (EQEQ | NE) expr                                      # equalityExpr
    | expr AMPERSAND expr                                        # bitwiseAndExpr
    | expr CARET expr                                            # bitwiseXorExpr
    | expr PIPE expr                                             # bitwiseOrExpr
    | expr AND expr                                              # logicalAndExpr
    | expr OR expr                                               # logicalOrExpr
    | expr ARROW expr COLON expr                                 # conditionalExpr
    ;
