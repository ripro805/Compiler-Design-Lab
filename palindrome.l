%{
	#include <stdio.h>
	#include <stdlib.h>
	#include "palindrome.tab.h"
%}

%%

[0-9]+ {yylval.f = yytext; return STR;}
[-+()*/] {return yytext[0];}
[ \t\n]	 {;}

%%

int yywrap()
{
return -1;
}
