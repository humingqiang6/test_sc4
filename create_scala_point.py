import random
import string
import os

# 定义Scala样例类的内容 (使用模板字符串避免格式化问题)
def create_scala_code(x, y):
    return f"""// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {{
  override def toString: String = s"Point($x, $y)"
}}

// 创建一个坐标点实例
val point = Point({x}, {y})

println(s"创建的坐标点: $point")
"""

# 生成随机坐标
x = round(random.uniform(-100, 100), 2)
y = round(random.uniform(-100, 100), 2)

# 生成Scala代码
formatted_scala = create_scala_code(x, y)

# 生成随机文件名
random_filename = "point_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".scala"

# 将样例类保存到随机命名的文件中
with open(random_filename, 'w') as f:
    f.write(formatted_scala)

print(f"Scala样例类已保存到文件: {random_filename}")
print(f"坐标点信息: Point({x}, {y})")

# 显示文件内容
print("\n文件内容:")
with open(random_filename, 'r') as f:
    print(f.read())