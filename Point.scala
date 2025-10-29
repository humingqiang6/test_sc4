// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个点的实例
  val point = Point(3.5, 4.2)
  println(s"创建的点: $point")
  
  // 将点的信息保存到文件
  import java.io.PrintWriter
  import scala.util.Random
  
  // 生成随机文件名
  val randomFileName = s"point_data_${Random.nextInt(10000)}.txt"
  
  val writer = new PrintWriter(randomFileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点信息已保存到文件: $randomFileName")
}