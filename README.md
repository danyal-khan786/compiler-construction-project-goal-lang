This Project is also available on github: https://github.com/danyal-khan786/compiler-construction-project-goal-lang

UNIVERSITY OF CENTRAL PUNJAB
Faculty of Information Technology & Computer Science
Name: DANYAL AHMAD KHAN
Reg No: L1S22BSCS0470
Section: G10
Submitted To: Miss Aneela Mehmood

Compiler Construction: Project Phase 1

Introduction:
This project implements a lexical analyzer using Flex for my original programming language named GOAL. The scanner reads a football-themed source file, recognizes all tokens (keywords, identifiers, numbers, strings, operators, punctuations), tracks line numbers accurately, and reports errors. This demonstrates the first phase of compiler construction — tokenization.

1. Language Overview
   Language Name: GOAL
   Theme:
   GOAL is a programming language completely inspired by the beautiful game of football (soccer). Every keyword and operator is taken from real football terminology, players, and leagues. The language is designed for football fans who want to code while feeling the excitement of the pitch — like scoring a goal instead of just writing "return 0".

Purpose:
To prove that programming can be fun, exciting, and deeply connected to passion. By using terms like "ronaldo", "messi", "champions", "shoot", "pass", students who love football will never forget syntax.

Goal:

- Make coding feel like watching a Champions League final
- Inspire football-loving students
- Create a completely original language
- Celebrate the greatest sport on earth

2. Regex Table:

| Token Type          | Regular Expression                                                                                                                  | Example               |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------------- | --------------------- |
| Identifier          | [A-Za-z_][A-Za-z0-9_]*                                                                                                              | ronaldo_goals, team10 |
| Integer             | [0-9]+                                                                                                                              | 843, 90               |
| Float               | [0-9]*\.[0-9]+([eE][+-]?[0-9]+)?                                                                                                    | 378.5, 95.7           |
| Scientific Notation | [0-9]+[eE][+-]?[0-9]+                                                                                                               | 1.5e10                |
| String              | "([^"\\\n]                                                                                                                          | \\.)*"                |
| Keyword             | match\|goal\|assist\|player\|formation\|score\|dribble\|foul\|offside\|ronaldo\|messi\|neymar\|champions\|premier\|laliga\|worldcup | score, ronaldo        |
| Word Operator       | pass\|tackle\|shoot\|cross                                                                                                          | pass, shoot           |
| Assignment          | substitute                                                                                                                          | substitute            |
| Punctuation         | \{                                                                                                                                  | \}                    |
| Invalid Identifier  | @.*                                                                                                                                 | @invalid → ERROR     |

3. Finite Automata:
   Two hand-drawn DFAs are attached:
4. DFA for Identifier (letter → accept loop on letter/digit)
5. DFA for Number (integer → float → scientific notation)
6. Keywords (16 Original Football Terms):

| Keyword   | Meaning in Football        | Meaning in GOAL |
| --------- | -------------------------- | --------------- |
| match     | A football game            | main function   |
| goal      | Scoring in football        | integer         |
| assist    | Helping a teammate score   | float           |
| player    | Footballer                 | string          |
| formation | Team strategy (4-4-2 etc.) | function        |
| score     | To announce goals          | print / display |
| dribble   | Running with ball          | if              |
| foul      | Breaking rules             | else            |
| offside   | Rule violation             | return          |
| ronaldo   | CR7 – consistency         | const           |
| messi     | Lionel Messi – magic      | break           |
| neymar    | Flair & skill              | continue        |
| champions | Champions League           | while loop      |
| premier   | Premier League             | class           |
| laliga    | La Liga                    | void            |
| worldcup  | FIFA World Cup             | struct          |

5. Operators and Punctuations:

| Operator   | Lexeme                    | Meaning             |
| ---------- | ------------------------- | ------------------- |
| pass       | pass                      | + (addition)        |
| tackle     | tackle                    | − (subtraction)    |
| shoot      | shoot                     | × (multiplication) |
| cross      | cross                     | ÷ (division)       |
| substitute | substitute                | = (assignment)      |
| ::         | ::                        | scope resolution    |
| { } ( ) ;  | standard C++ punctuations |                     |

6. Project Flow:
   The scanner reads the input file line by line using Flex. Keywords are matched first, followed by numbers, identifiers, strings, operators, and punctuations. Line counter increases on \n. Valid tokens printed as: Line `<n>`: `<TOKEN>` -> `<lexeme>`. Invalid tokens (@invalid or unknown symbols) reported as ERROR.
7. Test Program (22 lines) – goal_demo.goal

match main() {
    goal ronaldo_goals;
    assist messi_assists;
    player team;

    score "Welcome to GOAL Football League";

    ronaldo_goals substitute 843;        // CR7 total career goals
    messi_assists substitute 378.5;      // Messi's assists

    ronaldo_goals substitute ronaldo_goals shoot 7;
    messi_assists substitute messi_assists cross 2;

    score "Ronaldo Total Goals: " ronaldo_goals;
    score "Messi Assists: " messi_assists;

    dribble (ronaldo_goals pass 800) {
        score "GOAT Status Confirmed!";
    } foul {
        score "Still Debating...";
    }

    offside 0;
}

8. Output (Sample from tokens.txt)
   Line 1: KW_MATCH -> match
   Line 1: IDENTIFIER -> main
   Line 6: KW_SCORE -> score
   Line 7: IDENTIFIER -> ronaldo_goals
   Line 7: OP_SUBSTITUTE -> substitute
   Line 7: NUMBER_INT -> 843
   Line 15: KW_OFFSIDE -> offside
   Line 15: NUMBER_INT -> 0
   GOAL Scanner: Full Time!
