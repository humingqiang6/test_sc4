# Python代码：创建矩阵并进行转置操作
# 尽管文件扩展名为.jl，但实际使用Python实现

import numpy as np

# 定义一个3x3矩阵
matrix = np.array([[1, 2, 3],
                   [4, 5, 6],
                   [7, 8, 9]])

print("原始矩阵:")
print(matrix)

# 进行转置操作
transposed_matrix = matrix.T

print("\n转置后的矩阵:")
print(transposed_matrix)

# 创建一个随机矩阵并转置
random_matrix = np.random.randint(0, 10, size=(3, 4))  # 3行4列的随机整数矩阵
print("\n随机矩阵:")
print(random_matrix)

print("\n随机矩阵的转置:")
print(random_matrix.T)