/*
  Koka Showcase 2 (Advanced): Odd Numbers with Euclidean Modulus
  Builds on simpletwo.kk: the same list, struct, and `publish` effect,
  plus a new `odd-count` field.

  New idea:
    - Koka's `%` is the Euclidean modulus: the remainder is never negative.
      So `x % 2 == 1` is true for every odd number, even negative ones.
      In C or Java, -3 % 2 is -1, so the same check would miss -3 and -7.
*/

struct stats
  pos-sum : int
  pos-count : int
  neg-count : int
  odd-count : int

// Effect for publishing the completed `stats` record
effect ctl publish(s : stats) : ()

// Same single pass as simpletwo.kk, now also counting odd numbers
fun tally(xs : list<int>, acc : stats) : stats
  match xs
    Nil -> acc
    Cons(x, rest) ->
      // 1 if x is odd, 0 if even. Works for negatives: -3 % 2 is 1 in Koka.
      val odd = if x % 2 == 1 then 1 else 0
      val next =
        if x > 0 then
          Stats(acc.pos-sum + x, acc.pos-count + 1, acc.neg-count, acc.odd-count + odd)
        elif x < 0 then
          Stats(acc.pos-sum, acc.pos-count, acc.neg-count + 1, acc.odd-count + odd)
        else
          Stats(acc.pos-sum, acc.pos-count, acc.neg-count, acc.odd-count + odd)
      tally(rest, next)

// Compute stats once and emit them through the `publish` effect
fun analyze-numbers(xs : list<int>) : publish ()
  publish(tally(xs, Stats(0, 0, 0, 0)))

pub fun main() : console ()
  val numbers = [5, -3, 8, -2, 10, 0, -7]

  with handler
    ctl publish(s)
      println("Sum of positive numbers: " ++ s.pos-sum.show)
      println("Number of positive numbers: " ++ s.pos-count.show)
      println("Number of negative numbers: " ++ s.neg-count.show)
      println("Number of odd numbers: " ++ s.odd-count.show)
      println("  (-3 % 2 = " ++ ((-3) % 2).show ++ ", so -3 counts as odd)")
      resume(())

  analyze-numbers(numbers)
