fun divide(x : int, y : int) : exn int
  if y == 0 then throw("cannot divide by zero")
  else x / y

fun safe-divide(x : int, y : int) : console int
  with try fn(err)
    println("error: " ++ err.message)
    0
  divide(x, y)

fun main()
  println(safe-divide(10, 2).show)
  println(safe-divide(10, 0).show)

// effect zero-divisor
  // ctl zero-divisor() : int

// fun divide(x : int, y : int) : zero-divisor int
  // val d = if y == 0 then zero-divisor() else y
  // x / d

// fun safe-divide(x : int, y : int) : console int
  // with ctl zero-divisor()
    // println("error: cannot divide by zero, using 1 instead")
    // resume(1)
  // divide(x, y)

// fun main()
  // println(safe-divide(10, 2).show)
  // println(safe-divide(10, 0).show)
