#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate and print elements:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each_with_index block to iterate with index:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

puts "\nUsing block with select to filter elements:"
numbers = array.select { |item| item.is_a?(Numeric) }
puts "Numbers only: #{numbers}"

puts "\nUsing block with map to transform elements:"
doubled_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"