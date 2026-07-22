# Compiler Lab

A collection of **Lex (Flex)** and **Yacc (Bison)** programs written for a Compiler
Design lab course. The programs cover lexical analysis (tokenizing, counting,
string utilities, number theory) and syntax analysis (grammars for arithmetic
expressions, declarations, and simple statements).

## Prerequisites

- `flex` (or `lex`)
- `bison` (or `yacc`)
- A C compiler (`gcc`)

## Building and Running

### Lex-only programs (`.l` files with no matching `.y` file)

```bash
flex program.l
gcc lex.yy.c -o program -lfl
./program
```

### Lex + Yacc programs (matching `.l` + `.y` pair)

```bash
bison -d program.y      # generates y.tab.c and y.tab.h
flex program.l           # generates lex.yy.c (expects y.tab.h)
gcc lex.yy.c y.tab.c -o program -lfl
./program
```

> Some `.l` files `#include` a project-specific header (e.g.
> `bintodec.tab.h`, `1906181_Assignment-6_Q2.tab.h`) instead of the default
> `y.tab.h`. When that happens, pass a matching output name to bison, e.g.:
> `bison -d -b bintodec bintodec.y` (produces `bintodec.tab.c` / `bintodec.tab.h`).

---

## Lexical Analyzer (Lex) Programs

### Number theory / math

| File | Description |
|---|---|
| `evenodd.l` | Reads an integer and reports whether it is even or odd. |
| `check_evenorodd_if_odd_is_itprime.l` | Checks even/odd, and if odd, additionally checks whether it is prime. |
| `factorial.l` | Computes the factorial of an entered number. |
| `sumofdig.l` | Computes the sum of digits of an entered number. |
| `rev.l` | Reverses the digits of an entered integer. |
| `prime.l` / `prime_number.l` | Two variants that check whether an entered number is prime. |
| `perfect.l` | Checks whether an entered number is a perfect number. |
| `armstrong.l` | Checks whether an entered number is an Armstrong number. |
| `strong.l` | Checks whether an entered number is a strong number (sum of factorials of digits). |
| `oct_deci.l` | Converts an octal number to its decimal equivalent. |

### String utilities

| File | Description |
|---|---|
| `str_len.l` | Computes the length of an entered string. |
| `rev_str.l` | Reverses an entered string. |
| `toggle_case.l` | Toggles the case of each letter in a string (upper↔lower). |
| `copy_string.l` | Copies one string into another and prints both. |
| `compare_string.l` | Compares two entered strings for equality. |
| `concatenate_string.l` | Concatenates two entered strings. |
| `check_substring.l` | Checks whether the second entered string is a substring of the first. |
| `count_occurrence.l` | Counts occurrences of a character within an entered string. |
| `remove_duplicate.l` | Removes duplicate characters from a string. |
| `string_sort.l` | Sorts the characters of a string alphabetically. |
| `char_freq.l` | Computes the frequency of each character in a string. |
| `count_vowel_consonant.l` | Counts vowels and consonants in an entered string. |
| `anagram.l` | Checks whether two entered strings are anagrams of each other. |
| `validroll.l` | Checks whether the entered number matches a hard-coded roll number. |

### Word / line / character statistics

| File | Description |
|---|---|
| `count_lines_spces_tabs.l` | Counts the number of lines, spaces, and tabs in the input. |
| `count_words_sc_lines_spc_tab.l` | Counts words, lines, spaces, tabs, and special characters together. |
| `maximum_number_of_char_in_word.l` | Finds the length of the longest word in the input. |
| `count_word_withlengthgreaterthan2.l` | Counts words whose length is greater than 2. |

### C-token / lexical counters (mini "count tokens in code" analyzers)

| File | Description |
|---|---|
| `count_keywords.l` | Counts occurrences of common C keywords. |
| `count_identifiers.l` | Counts identifiers (excluding keywords). |
| `count_operators.l` | Counts all arithmetic, relational, and logical operators. |
| `count_arithmetic.l` | Counts arithmetic operators (`+ - * / %`). |
| `count_relational.l` | Counts relational operators (`== != < > <= >=`). |
| `count_logical.l` | Counts logical operators (`&& \|\| !`). |
| `count_assignment.l` | Counts assignment operators (`= += -= *= /= %=`). |
| `count_brackets.l` | Counts brackets `() {} []`. |
| `count_delimiters.l` | Counts delimiters (`, ; :`). |
| `count_punctuation.l` | Counts punctuation symbols (`. , ; : ! ?`). |
| `count_sp_char.l` | Counts special (non-alphanumeric, non-whitespace) characters. |

---

## Lex + Yacc (Parser) Programs

Each pair below consists of a lexer (`.l`) that tokenizes the input and a
grammar (`.y`) that validates/evaluates it.

| Pair | Description |
|---|---|
| `calc.l` / `calc.y` | Evaluates arithmetic expressions (`+ - * / %`, parentheses) and prints the computed result. |
| `expr.l` / `expr.y` | Validates arithmetic expressions with operator precedence built directly into the grammar (`E`, `T`, `F` levels) using numbers and identifiers. |
| `infix.l` / `infix.y` | Validates infix arithmetic expressions using `%left` precedence declarations. |
| `precedence.l` / `precedence.y` | Validates arithmetic expressions with explicit operator-precedence rules (numbers only, no identifiers). |
| `validation.l` / `validation.y` | Validates whether an arithmetic expression (numbers and identifiers) is syntactically correct. |
| `palindrome.l` / `palindrome.y` | Checks whether a numeric string is a palindrome. |
| `anbn.l` / `anbn.y` | Recognizes strings of the form aⁿbⁿ. |
| `balanced.l` / `balanced.y` | Checks whether a string of parentheses is balanced. |
| `bintodec.l` / `bintodec.y` | Converts a binary number to its decimal equivalent. |
| `ifelse.l` / `ifelse.y` | Validates the syntax of a simple `if` / `if-else` statement. |
| `var.l` / `var.y` | Validates a variable declaration statement (`int/float/char` followed by a comma-separated identifier list). |
| `vardec.l` / `vardec.y` | Validates a variable declaration, additionally allowing initialization (`id = number`). |
| `variable.l` / `variable.y` | Validates a simple assignment statement (`id = expr`) with arithmetic on the right-hand side. |
| `validstring.l` / `validstring.y` | Validates strings against the grammar `S → AᵐXBᵐ CⁿYDⁿ` (nested `A...B` / `C...D` pairs). |
| `valididopandkey.l` / `valididopandkey.y` | Reads C-like source from `input.c` and counts numbers, keywords, identifiers, and operators via the grammar. |

---

## Notes

- Most `.l` files rely on the default Flex/Bison convention of including
  `y.tab.h`, so build them with plain `bison -d file.y` followed by
  `flex file.l`.
- A few programs (`bintodec.l`, `valididopandkey.l`, `validstring.l`) include a
  custom-named header, so bison must be invoked with a matching `-b` (file
  prefix) option, or the `#include` in the `.l` file should be adjusted to
  match the header bison actually generates.
- `valididopandkey.y` expects an `input.c` file in the working directory to
  parse — create one before running it.
