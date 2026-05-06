#include "semantic.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* ── symbol table: fixed array of 100 entries ── */
#define MAX_SYMBOLS 100

static char *symTable[MAX_SYMBOLS];
static int   symCount = 0;

/* ── lookup helper ── */
static int findVar(const char *name) {
    for (int i = 0; i < symCount; i++)
        if (strcmp(symTable[i], name) == 0)
            return i;
    return -1;
}

/* ── called when "let x = ..." is parsed ── */
void declareVar(const char *name) {
    if (findVar(name) != -1) {
        fprintf(stderr, "Semantic WARNING: '%s' already declared (re-declaring).\n", name);
        return;
    }
    if (symCount >= MAX_SYMBOLS) {
        fprintf(stderr, "Semantic ERROR: symbol table full.\n");
        exit(1);
    }
    symTable[symCount++] = strdup(name);
    printf("Semantic: Variable '%s' declared.\n", name);
}

/* ── called when a variable is used in an expression ── */
void checkVar(const char *name) {
    if (findVar(name) == -1) {
        fprintf(stderr, "Semantic ERROR: Variable '%s' used before declaration.\n", name);
        exit(1);
    }
}
