%{
#include<stdio.h>
#include<string.h>

char str[1000];
%}

%%

.*{

strcpy(str,yytext);

int freq[256]={0};

for(int i=0;i<strlen(str);i++)
    freq[(int)str[i]]++;

for(int i=0;i<256;i++)
{
    if(freq[i]!=0)
        printf("%c = %d\n",i,freq[i]);
}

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