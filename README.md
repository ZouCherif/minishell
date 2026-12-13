# Minishell — Unix systems programming

Academic group project in C, Licence 3 Informatique (Université de Picardie Jules Verne). Implemented with Farid Sad Saoud.

## Overview

A small Unix command interpreter exploring process creation, command parsing, file descriptors and environment management. It is an educational shell, not a POSIX-compliant or production shell.

## Implemented features

- Command tokenization and environment variable substitution.
- External program execution using fork, execvp and waitpid.
- Pipelines and input/output/error redirection using pipe, open and dup2.
- Built-in commands for directory changes, environment management and exit.
- Command separators, conditional execution and background execution.

## Build and try

Use a Unix-like development environment with a C compiler and Make.

```sh
make
./minishell
```

Try simple local commands such as `echo hello`, `pwd`, `ls | wc -l` or `echo hello > output.txt`. The original examples are in [doc/Exemples.txt](doc/Exemples.txt).

```sh
make clean
```

## Source layout

| File | Role |
| --- | --- |
| src/main.c | Interactive input loop and command sequencing |
| src/parser.c | Tokenization, whitespace handling and variable substitution |
| src/cmd.c | Command construction, process execution and descriptors |
| src/builtin.c | Built-in shell commands |

## Limitations

This is historical academic code. Parsing edge cases, error paths, resource management and POSIX compatibility require further testing and review. A successful build alone does not establish correctness or security. Do not use it as a restricted shell or security boundary.

[Original project documentation](doc/Minishell%20documentation.pdf)
