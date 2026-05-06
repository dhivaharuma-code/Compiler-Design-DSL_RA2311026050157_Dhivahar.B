#include "ast.h"
#include <stdlib.h>
#include <string.h>
#include <stdio.h>

/* ── helper: allocate and zero a node ── */
static ASTNode *newNode(NodeType t) {
    ASTNode *n = calloc(1, sizeof(ASTNode));
    if (!n) { fprintf(stderr, "Out of memory\n"); exit(1); }
    n->type = t;
    return n;
}

/* ── constructors ── */

ASTNode *makeNumber(int val) {
    ASTNode *n = newNode(NODE_NUMBER);
    n->ival = val;
    return n;
}

ASTNode *makeIdent(char *name) {
    ASTNode *n = newNode(NODE_IDENT);
    n->name = strdup(name);
    return n;
}

ASTNode *makeAssign(char *name, ASTNode *expr) {
    ASTNode *n = newNode(NODE_ASSIGN);
    n->name  = strdup(name);
    n->right = expr;
    return n;
}

ASTNode *makeBinary(OpType op, ASTNode *left, ASTNode *right) {
    ASTNode *n = newNode(NODE_BINARY);
    n->op    = op;
    n->left  = left;
    n->right = right;
    return n;
}

ASTNode *makePrint(ASTNode *expr) {
    ASTNode *n = newNode(NODE_PRINT);
    n->left = expr;
    return n;
}

ASTNode *makeIf(ASTNode *left, ASTNode *right, ASTNode *body) {
    ASTNode *n = newNode(NODE_IF);
    n->left  = left;    /* LHS of > comparison */
    n->right = right;   /* RHS of > comparison */
    n->body  = body;    /* statement list inside if block */
    return n;
}

/* ── recursive free ── */
void freeAST(ASTNode *node) {
    if (!node) return;
    freeAST(node->left);
    freeAST(node->right);
    freeAST(node->body);
    freeAST(node->next);
    free(node->name);
    free(node);
}
