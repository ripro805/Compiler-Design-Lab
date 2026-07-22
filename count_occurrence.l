%{
#include<stdio.h>
#include<string.h>

char str[100], ch;
int step = 0;
%}

%%

[a-zA-Z]+ {
    if(step == 0)
    {
        strcpy(str, yytext);
        step++;
    }
    else
    {
        ch = yytext[0];

        int count = 0;
        for(int i = 0; str[i] != '\0'; i++)
        {
            if(str[i] == ch)
                count++;
        }

        printf("Character '%c' occurred %d times.\n", ch, count);
        return 0;
    }
}

[ \t\n]+ ;

.

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter string and character: ");
    yylex();
    return 0;
}