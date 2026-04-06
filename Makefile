PROG=calc

CFLAGS=-DPROG="$(PROG)"

all: $(PROG)

clean:
	rm -f *.tab.* lex.yy.*
	rm -f *.o $(PROG)
	rm -f *~ \#*

$(PROG).tab.c $(PROG).tab.h: $(PROG).y
	bison -d $<

lex.yy.c: $(PROG).l
	flex $<

hash.o: hash.c hash.h
	gcc -c hash.c

$(PROG): $(PROG).tab.o lex.yy.o hash.o
	gcc -o $@ $(PROG).tab.o lex.yy.o hash.o -ll
	chmod +x $@