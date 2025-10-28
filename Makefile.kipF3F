# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 

# Define the executable name
TARGET = main
# Define source files
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: build
	@echo "Running tests..."
	./$(TARGET)
	@echo "Tests completed."

# Clean target
.PHONY: clean
clean:
	rm -f $(OBJECTS) $(TARGET)

# Install dependencies (if any)
.PHONY: install
install:
	@echo "Installing dependencies..."

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build  - Compile the project"
	@echo "  test   - Run tests"
	@echo "  clean  - Remove generated files"
	@echo "  all    - Build the project (default)"
	@echo "  help   - Show this help message"