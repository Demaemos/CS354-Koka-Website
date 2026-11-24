/*
  Create a student grade management program that 
  analyzes a collection of student grades.
*/

// example list [85, 92, 67, 48, 76, 95, 53, 39]
// a passing grade is 60 or higher
fun calculate-total(grades : list<int>) : int
  match grades
    Nil -> 0
    Cons(grade, rest) ->
      grade + calculate-total(rest)

fun count-students(grades : list<int>) : int
  match grades
    Nil -> 0
    Cons(_, rest) ->
      1 + count-students(rest)

fun calculate-average(grades : list<int>) : int
  calculate-total(grades) / count-students(grades)

fun count-passed(grades : list<int>) : int
  match grades
    Nil -> 0
    Cons(grade, rest) ->
      if grade >= 60
        then 1 + count-passed(rest)
        else count-passed(rest)

fun count-failed(grades : list<int>) : int
  match grades
    Nil -> 0
    Cons(grade, rest) ->
      if grade < 60
        then 1 + count-failed(rest)
        else count-failed(rest)

fun find-highest(grades : list<int>) : int
  match grades
    Nil -> 0
    Cons(grade, Nil) -> grade
    Cons(grade, rest) ->
      val highest-rest = find-highest(rest)
      if grade > highest-rest
        then grade
        else highest-rest

fun main()
  val grades = Cons(85, Cons(92, Cons(67,
    Cons(48, Cons(76, Cons(95, Cons(53,
      Cons(39, Nil))))))))

  println("STUDENT GRADE REPORT")
  println("--------------------")

  println("Total grades:")
  println(calculate-total(grades))

  println("Average grade:")
  println(calculate-average(grades))

  println("Highest grade:")
  println(find-highest(grades))

  println("Students passed:")
  println(count-passed(grades))

  println("Students failed:")
  println(count-failed(grades))
