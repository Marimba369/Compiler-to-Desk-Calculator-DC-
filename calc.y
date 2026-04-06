%{ // -*- Bison -*-

#include <stdlib.h>
#include <stdio.h>
#include "hash.h"
#include <string.h>

void yyerror (char const *e) {
  fprintf (stderr, "ouch: %s\n", e);
  exit(1);
}

void yywrap() {}

int yylex(); // definido no lex

enum Registers{
  INIT1 = 48,   // '0'
  LIMIT1 = 57,  // '9'
  INIT2 = 65,   // 'A'
  LIMIT2 = 90,  // 'Z'
  INIT3 = 97,   // 'a'
  LIMIT3 = 122  // 'z'
};

static int currentRegister = INIT1;

char nextRegister()
{
    if (currentRegister > LIMIT3)
        yyerror("No Register available!");

    char r = currentRegister;  

    currentRegister++;

    if (currentRegister == LIMIT1 + 1)
        currentRegister = INIT2;

    else if (currentRegister == LIMIT2 + 1)
        currentRegister = INIT3;

    return r;
}

char associate(char *variableName)
{
  char registerName = nextRegister();

  insert(variableName, registerName);
  return registerName;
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
                          char *variableName = $1;
                          char registerName = findByValue(variableName);
                            
                          if( registerName == '\0' ){
                            registerName = associate(variableName); 
                          }
                          printf("s%c\n", registerName);
                       }
      | ID EOL         {
                          char registerName = findByValue($1);

                          if ( registerName == '\0' ){
                            printf("0\n");   
                          }
                          else{
                            printf("l%c p\n", registerName);
                          } 
                       }
      | expr EOL       { printf("p \n"); fflush(stdout); }
      | EOL            { printf("\n"); }


expr : NUM           { printf(" %d ", $1); }
     | ID            { 
                        char registerName  = findByValue($1);

                        if ( registerName == '\0' ){
                          printf(" 0 ");    
                        }
                        else{
                          printf(" l%c ", registerName);
                        }
                     }
     | expr '+' expr { printf(" + "); }
     | expr '-' expr { printf(" - "); }
     | expr '*' expr { printf(" * "); }
     | expr '/' expr { printf(" / "); }
     | expr '^' expr { printf(" ^ "); }
     | '(' expr ')'  ;

%%

int main (int argc, char **argv) {
  //fprintf (stderr, "help me!\n");
  createHash();
  yyparse();
}
