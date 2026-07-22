%{
#include<stdio.h>
#include<stdlib.h>

long long fact(int n)
{
    long long f=1;

    for(int i=1;i<=n;i++)
        f*=i;

    return f;
}
%}

%%

[0-9]+
{
    int n=atoi(yytext);

    printf("Factorial = %lld\n",fact(n));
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