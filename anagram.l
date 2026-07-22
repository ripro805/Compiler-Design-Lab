%{
#include<stdio.h>
#include<string.h>

char s1[100],s2[100];
%}

%%

.*{

printf("Enter Second String : ");
scanf("%s",s2);

strcpy(s1,yytext);

int f1[256]={0};
int f2[256]={0};

for(int i=0;i<strlen(s1);i++)
    f1[(int)s1[i]]++;

for(int i=0;i<strlen(s2);i++)
    f2[(int)s2[i]]++;

int flag=1;

for(int i=0;i<256;i++)
{
    if(f1[i]!=f2[i])
    {
        flag=0;
        break;
    }
}

if(flag)
    printf("Anagram\n");
else
    printf("Not Anagram\n");

}

%%

int main()
{
    printf("Enter First String : ");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}