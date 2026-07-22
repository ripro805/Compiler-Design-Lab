%{
#include "ifelse.tab.h"
%}

%%

"if"        return IF;
"else"      return ELSE;

[a-zA-Z_][a-zA-Z0-9_]*   return ID;

"("     return '(';
")"     return ')';
"{"     return '{';
"}"     return '}';

";"     return ';';

[ \t\n] ;

.

%%

int yywrap()
{
    return 1;
}