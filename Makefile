# Makefile with compile and clean targets

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99

# Source files and target executable
SOURCES = $(wildcard *.c)
TARGET = program

# Default target
all: $(TARGET)

# Compile target
$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

# Clean target
clean:
	rm -f $(TARGET) *.o

# Phony targets
.PHONY: all clean