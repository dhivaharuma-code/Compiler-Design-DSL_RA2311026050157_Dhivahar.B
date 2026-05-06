%{
#include "ast.h"
#include "parser.tab.h"
#include <string.h>
#include <stdlib.h>
%}

%%

"let"       { return LET; }
"print"     { return PRINT; }
"if"        { return IF; }
"then"      { return THEN; }
"end"       { return END; }

[0-9]+      { yylval.ival = atoi(yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.sval = strdup(yytext); return IDENTIFIER; }

"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return STAR; }
"="         { return EQUAL; }
">"         { return GT; }

[ \t\n\r]   { /* skip whitespace */ }
.           { fprintf(stderr, "Unknown char: %s\n", yytext); }

%%

int yywrap() { return 1; }
