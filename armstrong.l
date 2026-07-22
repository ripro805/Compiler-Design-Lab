%{
#include<stdio.h>
#include<stdlib.h>
#include<math.h>

int armstrong(int n)
{
    int temp=n;
    int digits=0;

    while(temp)
    {
        digits++;
        temp/=10;
    }

    temp=n;

    int sum=0;

    while(temp)
    {
        int r=temp%10;
        sum+=pow(r,digits);
        temp/=10;
    }

    return sum==n;
}
%}

%%

[0-9]+
{
    int n=atoi(yytext);

    if(armstrong(n))
        printf("%d is Armstrong\n",n);
    else
        printf("%d is Not Armstrong\n",n);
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