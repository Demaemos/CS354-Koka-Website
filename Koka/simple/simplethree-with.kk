
import std/num/float64
// a is a list of ints it prints
fun basic-with(aint : list<int>) {
  with x <- foreach(aint)
  println(x)
}

// the same function but it returns a list of ints incremented by one
fun inc-all(aint : list<int>) : list<int> {
  aint.map(fn(x) { x + 1 })
}

// Converts to a float then subtacts 0.5
fun subtract-float(b : list<int>) : list<float64> {
  // This does not work like it would in c there is no implict conversion
  // a.map(fn(x) { x - 0.5 }) 
  b.map(fn(bf) { bf.float64 - 0.5 })
}

// ... And a new print function 
fun with-print-float64(c : list<float64>) {
  with x <- foreach(c)
  println(x)
}

fun main() {
  val a = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
  basic-with(a)
  print("\n")

  val b = inc-all(a)
  basic-with(b)
  print("\n")

  val c = subtract-float(b)
  with-print-float64(c)
}