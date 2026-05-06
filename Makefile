CC      = gcc
CFLAGS  = -Wall -Wno-unused-function -g
TARGET  = compiler
SRCDIR  = src
OUTDIR  = output

FLEX_C  = $(SRCDIR)/lex.yy.c
BISON_C = $(SRCDIR)/parser.tab.c
BISON_H = $(SRCDIR)/parser.tab.h

SRCS    = $(SRCDIR)/ast.c \
          $(SRCDIR)/semantic.c \
          $(SRCDIR)/codegen.c \
          $(SRCDIR)/main.c

FLEX    = /opt/homebrew/opt/flex/bin/flex
BISON   = /opt/homebrew/opt/bison/bin/bison
LLC     = /opt/homebrew/opt/llvm/bin/llc

.PHONY: all clean run1 run2 run3

$(BISON_C) $(BISON_H): $(SRCDIR)/parser.y
	$(BISON) -d -o $(BISON_C) $(SRCDIR)/parser.y

$(FLEX_C): $(SRCDIR)/lexer.l $(BISON_H)
	$(FLEX) -o $(FLEX_C) $(SRCDIR)/lexer.l

all: $(BISON_C) $(BISON_H) $(FLEX_C)
	mkdir -p $(OUTDIR)
	$(CC) $(CFLAGS) -I$(SRCDIR) \
	      -I/opt/homebrew/opt/flex/include \
	      $(FLEX_C) $(BISON_C) $(SRCS) \
	      -o $(TARGET) \
	      -L/opt/homebrew/opt/flex/lib -lfl

run1: all
	./$(TARGET) test/input1.dsl
	$(LLC) $(OUTDIR)/output.ll -relocation-model=pic -o $(OUTDIR)/output.s
	$(CC) $(OUTDIR)/output.s -o $(OUTDIR)/program
	@echo "--- Output ---"
	./$(OUTDIR)/program

run2: all
	./$(TARGET) test/input2.dsl
	$(LLC) $(OUTDIR)/output.ll -relocation-model=pic -o $(OUTDIR)/output.s
	$(CC) $(OUTDIR)/output.s -o $(OUTDIR)/program
	@echo "--- Output ---"
	./$(OUTDIR)/program

run3: all
	./$(TARGET) test/input3_error.dsl || true

clean:
	rm -f $(FLEX_C) $(BISON_C) $(BISON_H)
	rm -f $(TARGET)
	rm -f $(OUTDIR)/*.ll $(OUTDIR)/*.s $(OUTDIR)/program
