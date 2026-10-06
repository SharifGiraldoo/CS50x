CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Wpedantic
CPPFLAGS = -I../include
CS50 = ../lib/cs50.c

# Compile any C source in this directory with the local CS50 library.
%: %.c
	$(CC) $(CFLAGS) $(CPPFLAGS) $< $(CS50) -o $@

.PHONY: clean
clean:
	rm -f *.exe
	rm -f *.o
