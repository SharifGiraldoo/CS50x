# Global CS50x configuration for GNU Make.
#
# This file is used by the repository's Git Bash make wrapper.
# It is independent of the current directory depth.

CS50X_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/..)
CS50X_INCLUDE := $(CS50X_ROOT)/include
CS50X_SOURCE := $(CS50X_ROOT)/lib/cs50.c

CC ?= gcc
CFLAGS ?= -std=c11 -Wall -Wextra -Wpedantic
CPPFLAGS += -I$(CS50X_INCLUDE)

# Build any C source in the current directory:
#     make name
# works from Week1, Week1/conditionals, Week2, or any deeper folder.
%: %.c
	$(CC) $(CFLAGS) $(CPPFLAGS) $< $(CS50X_SOURCE) $(LDFLAGS) -o $@
