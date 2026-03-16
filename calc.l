%{

#include "calc.tab.h"

%}

%%

[0-9]+		{ yylval.num = atoi(yytext); return NUM; }

"("		return '(';
")"		return ')';
"+"		return '+';
"-"		return '-';
"*"		return '*';
"/"		return '/';

;		return EOL;
\n		return EOL;
<<EOF>>         yyterminate();

[ \t]+		{}

%%
