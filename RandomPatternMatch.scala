object RandomPatternMatch extends App {
  def describeValue(x: Any): String = x match {
    case i: Int if i < 0 => s"Negative integer: $i"
    case i: Int => s"Positive or zero integer: $i"
    case s: String if s.length > 5 => s"Long string: $s"
    case s: String => s"Short string: $s"
    case _: List[_] => "A list of unknown elements"
    case Nil => "An empty list"
    case p: (Int, Int) => s"A tuple of two integers: ${p._1} and ${p._2}"
    case Some(value) => s"An Option containing: $value"
    case None => "An empty Option"
    case _ => "Unknown value"
  }

  // Ejemplos de uso
  println(describeValue(-5))
  println(describeValue(42))
  println(describeValue("Hello"))
  println(describeValue("Scala Programming"))
  println(describeValue(List(1, 2, 3)))
  println(describeValue(Nil))
  println(describeValue((10, 20)))
  println(describeValue(Some("data")))
  println(describeValue(None))
  println(describeValue(Map("key" -> "value")))
}