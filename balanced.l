%{
#include "y.tab.h"
%}

%%

"("     return LP;
")"     return RP;
"\n"    return '\n';
[ \t]   ;
.       return yytext[0];

%%

int yywrap()
{
    return 1;
}