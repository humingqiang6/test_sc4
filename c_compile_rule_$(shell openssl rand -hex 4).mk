# Makefile for C program compilation

# Compiler
CC = gcc

# Compiler flags
CFLAGS = -Wall -Wextra -std=c99 -g

# Source files (adjust these based on your project)
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Executable name
TARGET = main

# Default target
.PHONY: all
all: $(TARGET)

# Compilation rule
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Object file compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
.PHONY: clean
clean:
	rm -f $(OBJECTS) $(TARGET)

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  all   - Compile the program (default)"
	@echo "  clean - Remove build artifacts"
	@echo "  help  - Show this help message"