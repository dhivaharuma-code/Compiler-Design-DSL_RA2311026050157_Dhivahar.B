%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ast.h"
#include "semantic.h"
#include "codegen.h"

/* root of the entire program AST */
ASTNode *programRoot = NULL;

int yylex(void);
void yyerror(const char *s);
%}

/* ── value types ── */
%union {
    int       ival;
    char     *sval;
    ASTNode  *node;
    OpType    op;
}

/* ── token declarations ── */
%token LET PRINT IF THEN END
%token EQUAL GT
%token <ival> NUMBER
%token <sval> IDENTIFIER

/* ── expression types ── */
%type <node> program stmtlist stmt expr
%type <op>   addop

/* ── operator precedence (low → high) ── */
%left PLUS MINUS
%left STAR

%token PLUS MINUS STAR

%%

/* ─────────── top-level ─────────── */
program
    : stmtlist  { programRoot = $1; }
    ;

/* ─────────── statement list ─────────── */
stmtlist
    : stmtlist stmt   {
            /* append $2 to the end of $1's chain */
            ASTNode *cur = $1;
            while (cur->next) cur = cur->next;
            cur->next = $2;
            $$ = $1;
        }
    | stmt            { $$ = $1; }
    ;

/* ─────────── single statement ─────────── */
stmt
    : LET IDENTIFIER EQUAL expr  {
            declareVar($2);
            $$ = makeAssign($2, $4);
            free($2);
        }
    | PRINT expr    { $$ = makePrint($2); }
    | IF expr GT expr THEN stmtlist END  {
            $$ = makeIf($2, $4, $6);
        }
    ;

/* ─────────── expressions ─────────── */
expr
    : expr addop expr  { $$ = makeBinary($2, $1, $3); }
    | expr STAR expr   { $$ = makeBinary(OP_MUL, $1, $3); }
    | NUMBER           { $$ = makeNumber($1); }
    | IDENTIFIER       {
            checkVar($1);
            $$ = makeIdent($1);
            free($1);
        }
    ;

addop
    : PLUS   { $$ = OP_ADD; }
    | MINUS  { $$ = OP_SUB; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Parse error: %s\n", s);
}
