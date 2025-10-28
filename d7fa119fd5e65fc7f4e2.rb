#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Using each block to iterate through the array and print elements
puts 'Using each block:'
array.each do |element|
  puts element
end

puts "\nUsing map block to print elements:"
array.map { |element| puts element }

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end
