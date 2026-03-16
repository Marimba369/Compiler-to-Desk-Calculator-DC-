%{ // -*- Bison -*-

#include <stdlib.h>
#include <stdio.h>

void yyerror (char const *e) {
  fprintf (stderr, "ouch: %s\n", e);
  exit(1);
}

void yywrap() {}

int yylex(); // definido no lex

%}

%token EOL
%token NUM

%start calc

%left '+' '-'
%left '*' '/'

%%

calc : linhas      { puts ("calc -> linhas"); } ;

linhas : linha         { puts ("linhas -> linha"); }
       | linhas linha  { puts ("linhas -> linhas linha"); };

linha : expr EOL       { puts ("linha -> expr"); }
      | EOL            { puts ("linha -> []"); };


expr : NUM           { printf("%d\n", $1); }
     | expr '+' expr { printf("+ \n"); }
     | expr '-' expr { printf("- \n"); }
     | expr '*' expr { printf("* \n"); }
     | expr '/' expr { printf("/ \n"); }
     | '(' expr ')' 
     ;

%%

int main (int argc, char **argv) {
  fprintf (stderr, "help me!\n");
  yyparse();
}
