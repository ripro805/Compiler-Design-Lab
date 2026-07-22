%{
#include<stdio.h>
#include<stdlib.h>

int prime(int n)
{
    if(n <= 1)
        return 0;

    for(int i=2; i*i<=n; i++)
    {
        if(n%i==0)
            return 0;
    }

    return 1;
}
%}

%%

[0-9]+
{
    int n = atoi(yytext);

    if(prime(n))
        printf("%d is Prime\n", n);
    else
        printf("%d is Not Prime\n", n);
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
    printf("Enter Number: ");
    yylex();
    return 0;
}