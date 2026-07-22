%{#include<stdio.h>
int count=0;%}
%%
"="|"+="|"-="|"*="|"/="|"%=" {count++;}
.|\n ;
%%
int yywrap(){return 1;}
int main(){yylex();printf("Assignment Operators = %d\n",count);}