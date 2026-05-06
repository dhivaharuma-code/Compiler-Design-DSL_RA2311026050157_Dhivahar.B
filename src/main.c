#include <stdio.h>
#include <stdlib.h>
#include "ast.h"
#include "codegen.h"

/* declared in parser.tab.c */
extern int   yyparse(void);
extern FILE *yyin;

/* root built by parser */
extern ASTNode *programRoot;

int main(int argc, char *argv[]) {
    printf("=== MathScript DSL Compiler ===\n");

    /* ── open source file ── */
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <input.dsl>\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if (!yyin) {
        fprintf(stderr, "Error: cannot open '%s'\n", argv[1]);
        return 1;
    }

    /* ── parse (drives lexer internally) ── */
    printf("Parsing...\n");
    if (yyparse() != 0) {
        fprintf(stderr, "Compilation aborted due to parse errors.\n");
        return 1;
    }
    fclose(yyin);
    printf("Parsing complete.\n");

    /* ── generate LLVM IR ── */
    const char *outPath = "output/output.ll";
    FILE *outFile = fopen(outPath, "w");
    if (!outFile) {
        /* fallback: try current dir */
        outFile = fopen("output.ll", "w");
        outPath  = "output.ll";
    }
    if (!outFile) {
        fprintf(stderr, "Error: cannot create output file\n");
        return 1;
    }

    printf("Generating LLVM IR → %s\n", outPath);
    codegenProgram(programRoot, outFile);
    fclose(outFile);

    printf("Done! LLVM IR written to: %s\n", outPath);
    printf("\nNext steps:\n");
    printf("  llc %s -o output/output.s\n", outPath);
    printf("  gcc output/output.s -o output/program\n");
    printf("  ./output/program\n");

    freeAST(programRoot);
    return 0;
}
