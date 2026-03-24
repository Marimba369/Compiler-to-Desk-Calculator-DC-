%{

#include "calc.tab.h"

%}

%%

[0-9]+		{ yylval.num = atoi(yytext); return NUM; }
[a-zA-Z][a-zA-Z0-9_]*	{ yylval.id = strdup(yytext); return ID; }

"("		return '(';
")"		return ')';
"+"		return '+';
"-"		return '-'; 
"*"		return '*';
"/"		return '/';
"^"     return '^';
"="     return '=';


;		return EOL;
\n		return EOL;
<<EOF>>         yyterminate();

[ \t]+		{}

%%
