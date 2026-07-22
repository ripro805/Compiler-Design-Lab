%{
#include <stdio.h>
#include <stdlib.h>

int isPrime(int n)
{
    if(n < 2)
        return 0;

    for(int i = 2; i * i <= n; i++)
    {
        if(n % i == 0)
            return 0;
    }

    return 1;
}
%}

%%

[0-9]+ {
    int n = atoi(yytext);

    printf("Prime Numbers from 1 to %d:\n", n);

    for(int i = 2; i <= n; i++)
    {
        if(isPrime(i))
            printf("%d ", i);
    }

    printf("\n");
    return 0;
}

[ \t\n]+ ;

. ;

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter N: ");
    yylex();
    return 0;
}