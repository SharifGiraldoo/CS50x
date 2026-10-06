# Global CS50x configuration for GNU Make.
#
# Loaded through the MAKEFILES environment variable so it works from
# directories that do not contain a local Makefile.

CS50X_ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))/..)
CS50X_INCLUDE := $(CS50X_ROOT)/include
CS50X_SOURCE := $(CS50X_ROOT)/lib/cs50.c

# Make <cs50.h> available to every C compilation.
override CPPFLAGS += -I$(CS50X_INCLUDE)

# Make the CS50 implementation available to every C executable.
override LDLIBS += $(CS50X_SOURCE)

# With no local Makefile, make name will build name.c in the current folder.
%: %.c
	$(CC) $(CFLAGS) $(CPPFLAGS) $< $(CS50X_SOURCE) $(LDFLAGS) -o $@
