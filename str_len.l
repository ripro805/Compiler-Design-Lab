%{
#include<stdio.h>
#include<string.h>
%}

%%

.* {

printf("Length = %d\n",(int)strlen(yytext));

}

%%

int main()
{
    printf("Enter String : ");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}