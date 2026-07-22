%{
#include<stdio.h>
#include<stdlib.h>

int perfect(int n)
{
    int sum=0;

    for(int i=1;i<n;i++)
    {
        if(n%i==0)
            sum+=i;
    }

    return sum==n;
}
%}

%%

[0-9]+
{
    int n=atoi(yytext);

    if(perfect(n))
        printf("%d is Perfect Number\n",n);
    else
        printf("%d is Not Perfect Number\n",n);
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