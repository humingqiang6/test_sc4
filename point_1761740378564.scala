// 坐标点样例类定义
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例使用
val examplePoint = Point(3.5, 4.2)
println(examplePoint)
