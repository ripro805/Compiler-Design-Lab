%{
#include<stdio.h>
#include<stdlib.h>
%}

%%

[0-9]+
{
    int n=atoi(yytext);
    int rev=0;

    while(n>0)
    {
        rev=rev*10+n%10;
        n/=10;
    }

    printf("Reverse = %d\n",rev);
}

[ \t\n]+ ;

. { printf("Invalid Input\n"); }

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter Number : ");
    yylex();
    return 0;
}