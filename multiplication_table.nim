proc printMultiplicationTable(size: int = 10) =
  ## Prints a multiplication table of given size (default 10x10)
  # Print header
  stdout.write("    ")
  for j in 1..size:
    stdout.write align($j, 4)
  stdout.write("\n")
  
  # Print separator line
  stdout.write("    ")
  for j in 1..size:
    stdout.write("----")
  stdout.write("\n")
  
  # Print multiplication table
  for i in 1..size:
    stdout.write align($i, 4)
    for j in 1..size:
      stdout.write align($(i * j), 4)
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)