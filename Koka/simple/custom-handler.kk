/*
  Koka Example: One Effect, Two Handlers
  Author: Roberto Jones

  `countdown` only says THAT it emits messages (its effect is `emit`).
  It does not decide WHAT happens to them. Each handler decides:
    - print-messages prints each message as soon as it is emitted
    - collect-messages gathers all the messages into a list
  The same function runs unchanged under both handlers.

  New ideas:
    - Declaring our own effect with `effect` and `ctl`
    - `ctl` handler clauses that call `resume` themselves,
      plus a `return` clause for the final result
    - Recursion adds the `div` (may not terminate) effect
*/

// Our own effect: emit a message out of a computation
effect emit
  ctl emit(msg : string) : ()

// Counts down from n, emitting one message per step
fun countdown(n : int) : <div,emit> ()
  if n > 0 then
    emit("T-minus " ++ n.show)
    countdown(n - 1)
  else
    emit("Liftoff!")

// Handler 1: print every message right away
fun print-messages(action)
  with ctl emit(msg)
    println("  " ++ msg)
    resume(())
  action()

// Handler 2: collect the messages into a list instead of printing
fun collect-messages(action)
  with handler
    return(x) []
    ctl emit(msg) Cons(msg, resume(()))
  action()

pub fun main()
  println("Handler 1: print each message")
  print-messages(fn() countdown(3))

  println("Handler 2: collect the messages")
  val msgs = collect-messages(fn() countdown(3))
  println("  Collected " ++ msgs.length.show ++ " messages: " ++ msgs.join(", "))
