%{
#include "vardec.tab.h"
%}

%%

"int"          return INT;
"float"        return FLOAT;
"char"         return CHAR;

[a-zA-Z_][a-zA-Z0-9_]*   return ID;
[0-9]+                   return NUMBER;

","          return ',';
";"          return ';';
"="          return '=';

[ \t\n] ;

.

%%

int yywrap()
{
    return 1;
}