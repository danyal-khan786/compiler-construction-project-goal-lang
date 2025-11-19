%{
/* GOAL Language - Lexical Analyzer (Phase 1)
   A programming language inspired by Football (Soccer)
   Student: Danyal Ahmad Khan
   Roll No: L1S22BSCS0470
   16 Keywords | 5 Football-themed Operators | Full originality
*/
#include <stdio.h>
#include <string.h>
int line_num = 1;

void print_token(const char *type, const char *lexeme) {
    printf("Line %d: %s -> %s\n", line_num, type, lexeme);
}
%}

%option noyywrap

DIGIT   [0-9]
LETTER  [A-Za-z_]
EXP     [eE][+-]?{DIGIT}+
ID      {LETTER}({LETTER}|{DIGIT})*
WS      [ \t\r]+

%%

\n                      { line_num++; }

\"([^\"\\\n]|\\.)*\"    { print_token("STRING", yytext); }

"match"         { print_token("KW_MATCH", yytext); }        // main
"goal"          { print_token("KW_GOAL", yytext); }         // int
"assist"        { print_token("KW_ASSIST", yytext); }       // float
"player"        { print_token("KW_PLAYER", yytext); }       // string
"formation"     { print_token("KW_FORMATION", yytext); }    // function
"score"         { print_token("KW_SCORE", yytext); }        // print
"dribble"       { print_token("KW_DRIBBLE", yytext); }      // if
"foul"          { print_token("KW_FOUL", yytext); }         // else
"offside"       { print_token("KW_OFFSIDE", yytext); }      // return
"ronaldo"       { print_token("KW_RONALDO", yytext); }      // const
"messi"         { print_token("KW_MESSI", yytext); }        // break
"neymar"        { print_token("KW_NEYMAR", yytext); }       // continue
"champions"     { print_token("KW_CHAMPIONS", yytext); }    // while
"premier"       { print_token("KW_PREMIER", yytext); }      // class
"laliga"        { print_token("KW_LALIGA", yytext); }       // void
"worldcup"      { print_token("KW_WORLDCUP", yytext); }     // struct

"pass"          { print_token("OP_PASS", yytext); }         // +
"tackle"        { print_token("OP_TACKLE", yytext); }       // -
"shoot"         { print_token("OP_SHOOT", yytext); }        // *
"cross"         { print_token("OP_CROSS", yytext); }        // /
"substitute"    { print_token("OP_SUBSTITUTE", yytext); }  // =

"::"            { print_token("PUNCT_SCOPE", yytext); }
"{"             { print_token("LBRACE", yytext); }
"}"             { print_token("RBRACE", yytext); }
"("             { print_token("LPAREN", yytext); }
")"             { print_token("RPAREN", yytext); }
";"             { print_token("SEMICOLON", yytext); }

{DIGIT}+{EXP}                   { print_token("NUMBER_EXP", yytext); }
{DIGIT}*"."{DIGIT}+({EXP})?     { print_token("NUMBER_FLOAT", yytext); }
{DIGIT}+                        { print_token("NUMBER_INT", yytext); }

{ID}                            { print_token("IDENTIFIER", yytext); }
{WS}                            { /* ignore */ }

@.*                             { printf("Line %d: ERROR -> %s (invalid identifier)\n", line_num, yytext); }
.                               { printf("Line %d: ERROR -> %s\n", line_num, yytext); }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *f = fopen(argv[1], "r");
        if (!f) { perror("File open error"); return 1; }
        yyin = f;
    }
    yylex();
    printf("\nGOAL Scanner: Full Time!\n");
    return 0;
}