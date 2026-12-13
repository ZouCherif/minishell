CC ?= gcc
CFLAGS ?= -Wall -O2
LDFLAGS ?=

objects := builtin.o main.o parser.o cmd.o

.PHONY: all clean
all: minishell

minishell: $(objects)
	$(CC) $(LDFLAGS) $^ -o $@

builtin.o: src/builtin.c src/builtin.h src/cmd.h
main.o: src/main.c src/parser.h src/cmd.h
parser.o: src/parser.c src/parser.h src/cmd.h
cmd.o: src/cmd.c src/cmd.h src/builtin.h

%.o:
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(objects) minishell
