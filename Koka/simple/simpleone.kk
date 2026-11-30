/*
  Koka Showcase 1: Effect Types & Scoped Local State
  Calculates area and perimeter, demonstrating explicit effect signatures,
  named/default parameters, and effect-tracked console output.
*/

// Pure total functions (no side effects)
fun area(width : int, height : int) : total int
  width * height

fun perimeter(width : int, height : int) : total int
  2 * (width + height)

// Explicitly declares the <console> effect
fun report-rectangle(width : int, height : int, label : string = "Rectangle") : console ()
  println(label)
  println("  Area:      " ++ area(width, height).show)
  println("  Perimeter: " ++ perimeter(width, height).show)

pub fun main() : console ()
  report-rectangle(8, 6)
  report-rectangle(width = 12, height = 5, label = "Garden Bed")