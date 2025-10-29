# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Source files (adjust these based on your project)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Executable name
TARGET = main

# Test executable name
TEST_TARGET = test_main

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(BUILDDIR)/$(TARGET)

$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: $(TEST_TARGET)
	./$(BUILDDIR)/$(TEST_TARGET)

$(TEST_TARGET): $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp)
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp) -o $(BUILDDIR)/$(TEST_TARGET)

# Clean target
.PHONY: clean
clean:
	rm -rf $(BUILDDIR)/*.o $(BUILDDIR)/$(TARGET) $(BUILDDIR)/$(TEST_TARGET)

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Compile and run tests"
	@echo "  clean - Remove build artifacts"
	@echo "  all   - Build the project (default)"
	@echo "  help  - Show this help message"