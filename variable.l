%{
#include "y.tab.h"
#include <stdlib.h>
%}

%%

[a-zA-Z][a-zA-Z0-9]*    return ID;
[0-9]+                  return NUMBER;

"="                     return '=';
"+"                     return '+';
"-"                     return '-';
"*"                     return '*';
"/"                     return '/';
"("                     return '(';
")"                     return ')';

\n                      return '\n';
[ \t]                   ;
.                       return yytext[0];

%%

int yywrap()
{
    return 1;
}