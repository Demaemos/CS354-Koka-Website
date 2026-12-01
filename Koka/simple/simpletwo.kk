/*
  Koka Showcase 2: Algebraic Effects + Pure Accumulator
  Computes positive sum, positive count, and negative count in a single pass
  using a `stats` struct and an algebraic effect without `var`.
*/

struct stats
  pos-sum : int
  pos-count : int
  neg-count : int

// Effect for publishing the completed `stats` record
effect ctl publish(s : stats) : ()

// Single-pass tail-recursive accumulator over the list
fun tally(xs : list<int>, acc : stats) : stats
  match xs
    Nil -> acc
    Cons(x, rest) ->
      val next =
        if x > 0 then
          Stats(acc.pos-sum + x, acc.pos-count + 1, acc.neg-count)
        elif x < 0 then
          Stats(acc.pos-sum, acc.pos-count, acc.neg-count + 1)
        else
          acc
      tally(rest, next)

// Compute stats once and emit them through the `publish` effect
fun analyze-numbers(xs : list<int>) : publish ()
  publish(tally(xs, Stats(0, 0, 0)))

pub fun main() : console ()
  val numbers = [5, -3, 8, -2, 10, 0, -7]

  with handler
    ctl publish(s)
      println("Sum of positive numbers: " ++ s.pos-sum.show)
      println("Number of positive numbers: " ++ s.pos-count.show)
      println("Number of negative numbers: " ++ s.neg-count.show)
      resume(())

  analyze-numbers(numbers)