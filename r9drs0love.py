#!/usr/bin/env python3
"""
Python equivalent of Ruby block iteration through arrays
Demonstrates similar functionality using Python functions and loops
"""

# Create an example array (list)
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

print("Original array:", array)

print("\nUsing for loop to iterate and print elements:")
for element in array:
    print("Element:", element)

print("\nUsing enumerate to iterate with index:")
for index, element in enumerate(array):
    print(f"Index: {index}, Element: {element}")

print("\nUsing list comprehension to filter elements:")
numbers = [item for item in array if isinstance(item, (int, float))]
print("Numbers only:", numbers)

print("\nUsing list comprehension to transform elements:")
doubled_numbers = [num * 2 for num in array if isinstance(num, (int, float))]
print("Doubled numbers:", doubled_numbers)

print("\nUsing map function (similar to Ruby's map block):")
# Using map with a lambda function
doubled_with_map = list(map(lambda x: x * 2 if isinstance(x, (int, float)) else x, array))
print("Mapped array:", doubled_with_map)

print("\nUsing filter function (similar to Ruby's select block):")
# Using filter with a lambda function
filtered_numbers = list(filter(lambda x: isinstance(x, (int, float)), array))
print("Filtered numbers:", filtered_numbers)

# Define a custom function that acts like a block
def print_element_with_custom_format(element, index=None):
    """Function that mimics a Ruby block for custom processing"""
    if index is not None:
        print(f"[{index}] -> {element}")
    else:
        print(f"Processing: {element}")

print("\nUsing custom function to process elements:")
for element in array:
    print_element_with_custom_format(element)

print("\nUsing custom function with enumerate:")
for index, element in enumerate(array):
    print_element_with_custom_format(element, index)