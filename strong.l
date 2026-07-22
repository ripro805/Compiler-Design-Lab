%{
#include<stdio.h>
#include<stdlib.h>

int fact(int n)
{
    int f=1;

    for(int i=1;i<=n;i++)
        f*=i;

    return f;
}

int strong(int n)
{
    int temp=n;
    int sum=0;

    while(temp)
    {
        int r=temp%10;
        sum+=fact(r);
        temp/=10;
    }

    return sum==n;
}
%}

%%

[0-9]+
{
    int n=atoi(yytext);

    if(strong(n))
        printf("%d is Strong Number\n",n);
    else
        printf("%d is Not Strong Number\n",n);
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