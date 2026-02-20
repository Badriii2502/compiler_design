%{
#include <stdio.h>
%}
DIGIT       [0-9]
OPERATOR    [+*-/]
PARENTHESIS [()]


%%

{DIGIT}+    { printf("NUMBER: %s\n", yytext); }
{OPERATOR}  { printf("OPERATOR: %s\n", yytext); }

[ \t\n]     ;

.           { printf("INVALID: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}
int main() {
    printf("Enter the arithmetic expression:\n");
    yylex();
    return 0;
}