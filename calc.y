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

%union{
  int num;
}

%token EOL
%token NUM 
%type <num> NUM 
%start calc

%left '+' '-'
%left '*' '/'

%%

calc : linhas     ;

linhas : linha        
       | linhas linha  ;

linha : expr EOL       { printf("p c \n"); fflush(stdout); }
      | EOL            ;


expr : NUM           { printf("%d\n", $1); }
     | expr '+' expr { printf("+\n"); }
     | expr '-' expr { printf("-\n"); }
     | expr '*' expr { printf("*\n"); }
     | expr '/' expr { printf("/\n"); }
     | '(' expr ')'  
     ;

%%

int main (int argc, char **argv) {
  //fprintf (stderr, "help me!\n");
  yyparse();
}
