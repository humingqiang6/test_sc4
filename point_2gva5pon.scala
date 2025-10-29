// Scala样例类定义坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point(\$x, \$y)"
}

// 示例用法
val point = Point(3.5, 4.2)
println(point)
