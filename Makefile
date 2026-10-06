CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Wpedantic
CPPFLAGS = -Iinclude
CS50 = lib/cs50.c

.PHONY: all clean

# Build a C program from a specific directory:
# make DIR=Week1 TARGET=name
all:
	@echo "Use: make DIR=Week1 TARGET=name"

%:
	@if [ -z "$(DIR)" ] || [ -z "$(TARGET)" ]; then \
		echo "Usage: make DIR=Week1 TARGET=name"; \
		exit 1; \
	fi
	$(CC) $(CFLAGS) $(CPPFLAGS) $(DIR)/$(TARGET).c $(CS50) -o $(DIR)/$(TARGET)

clean:
	@find . -type f \( -name "*.exe" -o -name "*.o" \) -not -path "./.git/*" -delete
