%{
#include<stdio.h>
int count=0;
%}
%%
"int"|"float"|"char"|"double"|"if"|"else"|"for"|"while"|"return" ;
[a-zA-Z_][a-zA-Z0-9_]* {count++;}
[ \t\n] ;
. ;
%%
int yywrap(){return 1;}
int main(){yylex();printf("Identifiers = %d\n",count);}