/*
  Koka Showcase 1 (Advanced): Geometry with Real Numbers
  Builds on simpleone.kk: instead of area and perimeter, it finds each rectangle's diagonal (pythag theorem) and the diagonal's angle.

  New ideas:
    - Importing std/num/float64 for real-number math (sqrt, atan2, pi)
    - Converting an int to a float64 with `.float64`
    - Printing decimals with a fixed number of digits (show-fixed)
    - `ddouble`: a higher-precision number type (about 31 digits
      instead of float64's 16), from std/num/ddouble
*/

import std/num/float64
import std/num/ddouble

// Pythagorean theorem: the diagonal of a width x height rectangle
fun diagonal(width : int, height : int) : float64
  val w = width.float64
  val h = height.float64
  sqrt(w * w + h * h)

// The same formula using ddouble.
fun precise-diagonal(width : int, height : int) : ddouble
  val w = width.ddouble
  val h = height.ddouble
  sqrt(w * w + h * h)

// Angle between the bottom edge and the diagonal.
// atan2 gives radians, so convert to degrees.
fun diagonal-angle(width : int, height : int) : float64
  val radians = atan2(height.float64, width.float64)
  radians * 180.0 / pi

fun report-rectangle(width : int, height : int, label : string = "Rectangle") : console ()
  println(label)
  println("  Diagonal:       " ++ diagonal(width, height).show-fixed(2))
  println("  Diagonal angle: " ++ diagonal-angle(width, height).show-fixed(2) ++ " degrees")

pub fun main() : console ()
  report-rectangle(8, 6)
  report-rectangle(width = 16, height = 9, label = "TV")

  // The diagonal of a 1 x 1 square is the square root of 2.
  println("Unit square diagonal (square root of 2):")
  println("  float64: " ++ diagonal(1, 1).show)
  println("  ddouble: " ++ precise-diagonal(1, 1).show)
