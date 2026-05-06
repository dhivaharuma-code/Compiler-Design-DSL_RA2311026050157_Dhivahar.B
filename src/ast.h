#ifndef AST_H
#define AST_H

/* ─────────────────────────────────────────
   AST Node Types
   ───────────────────────────────────────── */
typedef enum {
    NODE_NUMBER,      /* integer literal:  42         */
    NODE_IDENT,       /* variable name:    x          */
    NODE_ASSIGN,      /* let x = expr                 */
    NODE_BINARY,      /* expr OP expr  (+, -, *)      */
    NODE_PRINT,       /* print expr                   */
    NODE_IF           /* if expr > expr then ... end  */
} NodeType;

/* ─────────────────────────────────────────
   Binary operator tag
   ───────────────────────────────────────── */
typedef enum { OP_ADD, OP_SUB, OP_MUL } OpType;

/* ─────────────────────────────────────────
   ASTNode struct  (recursive tree)
   ───────────────────────────────────────── */
typedef struct ASTNode {
    NodeType type;

    /* value fields (used based on NodeType) */
    int   ival;          /* NODE_NUMBER  */
    char *name;          /* NODE_IDENT / NODE_ASSIGN */
    OpType op;           /* NODE_BINARY              */

    /* children */
    struct ASTNode *left;
    struct ASTNode *right;
    struct ASTNode *body; /* NODE_IF: list of statements in the block */
    struct ASTNode *next; /* sibling: next statement in a list        */
} ASTNode;

/* ─────────────────────────────────────────
   Constructor helpers (defined in ast.c)
   ───────────────────────────────────────── */
ASTNode *makeNumber(int val);
ASTNode *makeIdent(char *name);
ASTNode *makeAssign(char *name, ASTNode *expr);
ASTNode *makeBinary(OpType op, ASTNode *left, ASTNode *right);
ASTNode *makePrint(ASTNode *expr);
ASTNode *makeIf(ASTNode *left, ASTNode *right, ASTNode *body);
void     freeAST(ASTNode *node);

#endif /* AST_H */
