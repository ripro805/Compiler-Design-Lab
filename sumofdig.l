%{
#include<stdio.h>
#include<stdlib.h>
%}

%%

[0-9]+
{
    int n=atoi(yytext);
    int sum=0;

    while(n>0)
    {
        sum+=n%10;
        n/=10;
    }

    printf("Sum of Digits = %d\n",sum);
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