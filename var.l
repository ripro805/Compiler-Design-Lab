%{
#include "var.tab.h"
#include <string.h>
%}

%%

"int"           { return INT; }
"float"         { return FLOAT; }
"char"          { return CHAR; }

[a-zA-Z_][a-zA-Z0-9_]*   { return ID; }

","             { return COMMA; }
";"             { return SEMICOLON; }

[ \t\n]         ;

.               { return yytext[0]; }

%%

int yywrap()
{
    return 1;
}