#!/usr/bin/env ruby

# Array traversal using blocks and printing elements
fruits = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Method 1: Using each block with do...end"
fruits.each do |fruit|
  puts fruit
end

puts "\nMethod 2: Using each block with curly braces"
fruits.each { |fruit| puts "Fruit: #{fruit}" }

puts "\nMethod 3: Using each_with_index block"
fruits.each_with_index do |fruit, index|
  puts "#{index + 1}. #{fruit}"
end

# Another example with numbers
numbers = [1, 2, 3, 4, 5]
puts "\nTraversing numbers array:"
numbers.each { |num| puts num * 2 }

