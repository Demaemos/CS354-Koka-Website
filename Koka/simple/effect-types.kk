fun square(x : int) : total int
  x * x

fun shout(msg : string) : console ()
  println(msg ++ "!")

fun half(x : int) : exn int
  if x % 2 == 1 then throw("odd number") else x / 2

fun main()
  println(square(4).show)
  shout("hello")
  println(half(10).show)
