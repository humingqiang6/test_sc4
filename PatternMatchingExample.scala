object PatternMatchingExample {
  def matchExample(x: Any): String = x match {
    case 1 => "One"
    case 2 => "Two"
    case 3 => "Three"
    case s: String if s.length > 5 => s"Long string: $s"
    case s: String => s"Short string: $s"
    case n: Int if n < 0 => s"Negative number: $n"
    case n: Int => s"Positive number: $n"
    case _ => "Unknown type"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(1))
    println(matchExample("Hello"))
    println(matchExample("Hello World"))
    println(matchExample(-5))
    println(matchExample(42))
    println(matchExample(List(1, 2, 3)))
  }
}