/*
  Simple example 2:
  Create a program that processes a list of integers and 
  returns the sum of all positive integers, the number of 
  positive numbers, and the number of negative numbers.
*/

// example list: [5, -3, 8, -2, 10, 0, -7]

fun sum-positive(xs : list<int>) : int
  match xs
    Nil -> 0
    Cons(x, rest) ->
      if x > 0
        then x + sum-positive(rest)
        else sum-positive(rest)

fun count-positive(xs : list<int>) : int
  match xs
    Nil -> 0
    Cons(x, rest) ->
      if x > 0
        then 1 + count-positive(rest)
        else count-positive(rest)

fun count-negative(xs : list<int>) : int
  match xs
    Nil -> 0
    Cons(x, rest) ->
      if x < 0
        then 1 + count-negative(rest)
        else count-negative(rest)

fun main() 
  val numbers = Cons(5, Cons(-3, Cons(8, Cons(-2, Cons(10, Cons(0, Cons(-7, Nil)))))))

  println("Sum of positive numbers: ")
  println(sum-positive(numbers))

  println("Number of positive number : ")
  println(count-positive(numbers))

  println("Number of negative numbers: ")
  println(count-negative(numbers))
