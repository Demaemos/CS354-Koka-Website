/*
  Koka Showcase 2: Algebraic Effects & Handlers
  Separates list traversal ("emitting" positive/negative numbers) from
  how statistics are accumulated via a custom algebraic effect and handler.
*/

// Define an algebraic effect for observing signed numbers
effect ctl observe(x : int) : ()

// Traverse a list once, emitting each non-zero element to the `observe` effect
fun scan-numbers(xs : list<int>) : observe ()
  match xs
    Nil -> ()
    Cons(x, rest) ->
      if x != 0 then observe(x)
      scan-numbers(rest)

// Struct to hold the three summary metrics
struct stats
  pos-sum : int
  pos-count : int
  neg-count : int

// Handle `observe` with mutable local state scoped to the handler
fun collect-stats(action : () -> <observe,local<h>> a) : local<h> a
  var pos-sum := 0
  var pos-count := 0
  var neg-count := 0

  with handler
    ctl observe(x)
      if x > 0 then
        pos-sum := pos-sum + x
        pos-count := pos-count + 1
      elif x < 0 then
        neg-count := neg-count + 1
      resume(())

  action()

fun summarize(xs : list<int>) : ()
  var pos-sum := 0
  var pos-count := 0
  var neg-count := 0

  with handler
    ctl observe(x)
      if x > 0 then
        pos-sum := pos-sum + x
        pos-count := pos-count + 1
      elif x < 0 then
        neg-count := neg-count + 1
      resume(())

  scan-numbers(xs)
  println("Sum of positive numbers: " ++ pos-sum.show)
  println("Number of positive numbers: " ++ pos-count.show)
  println("Number of negative numbers: " ++ neg-count.show)

pub fun main() : <console,div> ()
  // List literal syntax in Koka: [5, -3, 8, -2, 10, 0, -7]
  val numbers = [5, -3, 8, -2, 10, 0, -7]
  summarize(numbers)