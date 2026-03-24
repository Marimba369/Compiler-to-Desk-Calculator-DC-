%{ // -*- Bison -*-

#include <stdlib.h>
#include <stdio.h>

void yyerror (char const *e) {
  fprintf (stderr, "ouch: %s\n", e);
  exit(1);
}

void yywrap() {}

int yylex(); // definido no lex

typedef struct {
  char name;
  int isdefined;
} Var;

Var vars[26];

int exist(char name) 
{
    return vars[name - 'a'].isdefined;
}

void define(char name) 
{
    vars[name - 'a'].isdefined = 1;
}

%}

%union{
  int num;
  char *id;
}

%token EOL
%token NUM 
%token ID
%type <id> ID
%type <num> NUM 

%start calc

%left '+' '-'
%left '*' '/'
%left '^'

%%

calc : linhas          ;

linhas : linha        
       | linhas linha  ;

linha : ID '=' expr EOL {
            char v = $1[0];
            define(v);
            printf("s%c\n", v);   
        }
       | ID EOL {
            char v = $1[0]  ;
            if (!exist(v))
                printf("0\n");    
            printf("l%c p\n", v);
        }
      | expr EOL       { printf("p c \n"); fflush(stdout); }
      | EOL            ;


expr : NUM           { printf("%d\n", $1); }
     | ID            { 
                        char v = $1[0];
                        if (!exist(v))
                            printf("0\n");    
                        printf("l%c\n", v);
                     }
     | expr '+' expr { printf("+\n"); }
     | expr '-' expr { printf("-\n"); }
     | expr '*' expr { printf("*\n"); }
     | expr '/' expr { printf("/\n"); }
     | expr '^' expr { printf("^\n"); }
     | '(' expr ')'  ;

%%

int main (int argc, char **argv) {
  //fprintf (stderr, "help me!\n");
  yyparse();
}
