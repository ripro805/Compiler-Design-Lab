%{
#include<stdio.h>
#include<ctype.h>
%}

%%

[a-zA-Z]+ {

    printf("After Toggle: ");

    for(int i = 0; yytext[i] != '\0'; i++)
    {
        if(isupper(yytext[i]))
            printf("%c", tolower(yytext[i]));
        else
            printf("%c", toupper(yytext[i]));
    }

    printf("\n");
    return 0;
}

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter string: ");
    yylex();
    return 0;
}