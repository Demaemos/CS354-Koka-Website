// A custom effect keeps terrain selection separate from map traversal.
struct map-context
  seed : int
  x : int
  y : int
  width : int
  height : int

effect ctl chooseTile(mc : map-context) : string

// A small coordinate-based PRNG makes each map reproducible from its seed.
fun seeded-roll(seed : int, x : int, y : int) : int
  (seed + x * 374761 + y * 668265 + x * y * 69069 + 1) % 100

fun distance(a : int, b : int) : int
  if a >= b then a - b else b - a

fun river-x(y : int, width : int) : int
  if y % 6 < 3 then width / 2 else width / 2 + 1

// The coast, winding river, and lake cluster give the random biomes structure.
fun tile-at(mc : map-context) : string
  val seed = mc.seed
  val x = mc.x
  val y = mc.y
  val width = mc.width
  val height = mc.height
  val roll = seeded-roll(seed, x, y)
  val lake-x = width / 3
  val lake-y = height / 2
  if x < 2 then
    "#"
  elif x == river-x(y, width) then
    "~"
  elif distance(x, lake-x) + distance(y, lake-y) <= 2 then
    "O"
  elif x > width * 2 / 3 && y < height / 3 && roll < 62 then
    "^"
  elif x < width / 2 && y > height / 2 && roll < 62 then
    "T"
  elif x > width * 2 / 3 && y > height / 2 && roll < 50 then
    "."
  elif roll < 16 then
    "T"
  elif roll < 27 then
    "^"
  elif roll < 42 then
    "."
  else
    ","

fun map-row(seed : int, y : int, x : int, width : int, height : int) : chooseTile string
  if x >= width then
    ""
  else
    chooseTile(Map-context(seed, x, y, width, height)) ++ map-row(seed, y, x + 1, width, height)

fun build-map(seed : int, y : int, width : int, height : int) : chooseTile list<string>
  if y >= height then
    Nil
  else
    Cons(map-row(seed, y, 0, width, height), build-map(seed, y + 1, width, height))

fun print-rows(rows : list<string>) : console ()
  match rows
    Nil -> ()
    Cons(row, rest) ->
      println(row)
      print-rows(rest)

pub fun main() : console ()
  val seed = 20261201
  val width = 12 + seeded-roll(seed, 13, 17) % 29
  val height = 6 + seeded-roll(seed, 19, 23) % 15

  // The handler interprets each tile request without mutable outer state.
  val rows =
    with handler
      ctl chooseTile(mc)
        resume(tile-at(mc))
    build-map(seed, 0, width, height)

  println("Terrain map (" ++ width.show ++ " x " ++ height.show ++ ")")
  print-rows(rows)
  println("")
  println("Legend:")
  println("#  Ocean")
  println("~  River")
  println("O  Lake")
  println("^  Mountains")
  println("T  Forest")
  println(".  Desert")
  println(",  Grassland")