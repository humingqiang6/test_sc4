#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组元素："
array.each do |element|
  puts element
end

# 使用另一种方式 - 使用块参数遍历
puts "\n使用另一种方式遍历："
array.each { |item| puts "元素: #{item}" }