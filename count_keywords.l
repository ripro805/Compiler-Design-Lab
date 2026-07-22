%{
#include<stdio.h>
int count=0;
%}
%%
"int"|"float"|"char"|"double"|"if"|"else"|"for"|"while"|"return"|"break"|"continue"|"void" {count++;}
[a-zA-Z_][a-zA-Z0-9_]* ;
[ \t\n] ;
. ;
%%
int yywrap(){return 1;}
int main(){printf("Enter Code:\n");yylex();printf("Total Keywords = %d\n",count);}