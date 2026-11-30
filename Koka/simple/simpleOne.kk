/*
  Simple example 1: Basic arithmetic operations
  Create a program that calculates the area and perimeter
  of a rectangle using its width and height.
*/

fun calculate-area(width: int, height: int) : int 
  width * height

fun calculate-perimeter(width: int, height: int) : int
  2 * (width + height)

fun main() 
  val width = 8
  val height = 6

  val area = calculate-area(width, height)
  val perimeter = calculate-perimeter(width, height)

  println("Rectangle Area: ")
  println(area)
  println("Rectangle Perimeter: ")
  println(perimeter)
