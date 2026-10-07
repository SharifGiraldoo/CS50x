# CS50x Makefile
ROOT := $(shell git -C "$(CURDIR)" rev-parse --show-toplevel 2>/dev/null)

ifeq ($(strip $(ROOT)),)
$(error This directory is not inside the CS50x Git repository)
endif

CC := gcc
CFLAGS := -std=c11 -Wall -Wextra -Wpedantic
CPPFLAGS := -I"$(ROOT)/include"
CS50 := "$(ROOT)/lib/cs50.c"

%: %.c
	$(CC) $(CFLAGS) $(CPPFLAGS) "$<" $(CS50) -o "$@.exe"

.PHONY: clean
clean:
	rm -f ./*.exe
	rm -f ./*.o
