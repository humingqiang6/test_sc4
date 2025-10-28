# 创建一个矩阵并进行转置操作

# 定义一个3x3矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 也可以使用 ' 作为转置操作符
transposed_matrix_alt = matrix'

println("\n使用 ' 操作符转置的矩阵:")
display(transposed_matrix_alt)

# 创建一个随机矩阵并转置
random_matrix = rand(Int, 3, 4)  # 3行4列的随机整数矩阵
println("\n随机矩阵:")
display(random_matrix)

println("\n随机矩阵的转置:")
display(transpose(random_matrix))