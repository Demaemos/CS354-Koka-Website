import std/num/random
import std/num/float64

fun update-stock-underlying(stock-actual: list<float64>) : <random, console> list<float64>
    // Random variation of +/- ~20%, slightly more likely to go up
    val updated = stock-actual.map(fn(x) { x * (0.90 + random-float64() * 0.32) })
    updated.foreach(fn(x) { println(x) })
    updated // Last element is return statement

fun stock-guess(stock-actual: list<float64>) : <random, console> list<float64>
    // Random variation of +/- 10%, balanced this time
    val updated = stock-actual.map(fn(x) { x * (0.9 + random-float64() * 0.20) })
    updated.foreach(fn(x) { println(x) })
    updated // Last element is return statement

fun simulation(stock-actual: list<float64>) : <random, console> list<float64>
    val next-actual = update-stock-underlying(stock-actual)
    println("")
    stock-guess(next-actual)

fun sell(stock-guess: list<float64>, buyer-stocks: list<int>, buyer-money: float64) : ( float64)
    val totals = zipwith(stock-guess, buyer-stocks, fn(stock, value) {
        stock * value.float64
    })
    
    val sum-float = totals.foldl(0.0, fn(acc, x) { acc + x })
    // val zero-list = buyer-stocks.map(fn(_) { 0 })
    val return-total = buyer-money + sum-float

    ( return-total )

effect buy-policy
    fun decide-shares(prices: list<float64>, cash: float64) : list<int>

fun buy (stock-guess: list<float64>, cash: float64) : <buy-policy, random, console> (list<int>, float64)
    val bought = decide-shares(stock-guess, cash)  
    val spent = zipwith(stock-guess, bought, fn(p, n) { p * float64(n) }).foldl(0.0, fn(acc, x) { acc + x })
    val new-money = cash - spent
    (bought, new-money)

fun buy-one-each-affordable(action : () -> <buy-policy | e> a) : < | e> a // |< e> a just inherents the other types
  with fun decide-shares(prices, cash)
    prices.map(fn(p) { if p > 0.0 && p <= cash then 1 else 0 })
  action()

fun buy-first(action : () -> <buy-policy | e> a) : < | e> a
  with fun decide-shares(prices, cash)
    match prices
      Nil -> []
      Cons(p, rest) ->
        val max-shares =
          if p > 0.0 && p <= cash then
            std/num/float64/int((cash / p).floor)
          else
            0
        Cons(max-shares, rest.map(fn(_) { 0 }))
  action()


// Sell everything at current prices; returns (empty holdings, cash)
fun cash-out(prices : list<float64>, buyer : (list<int>, float64)) : (list<int>, float64)
  (buyer.fst.map(fn(_) { 0 }), sell(prices, buyer.fst, buyer.snd))


fun rebuy-one-each(prices, money)
  with buy-one-each-affordable
  buy(prices, money)

fun rebuy-first(prices, money)
  with buy-first
  buy(prices, money)

fun main()
  var current := [4.0, 4.2, 4.4, 5.0]

  var buyer1 := ([0, 0, 0, 0], 20.0)   // buy-one-each-affordable
  var buyer2 := ([0, 0, 0, 0], 20.0)   // buy-first

  repeat(5)
    current := simulation(current)
    println("")

    // Cash out both buyers
    val cashed-out1 = sell(current, buyer1.fst, buyer1.snd)
    buyer1 := (buyer1.fst.map(fn(_) { 0 }), cashed-out1)

    val cashed-out2 = sell(current, buyer2.fst, buyer2.snd)
    buyer2 := (buyer2.fst.map(fn(_) { 0 }), cashed-out2)

    // Buyer 1 buys under its policy
    with buy-one-each-affordable
    val (next-stocks1, next-money1) = buy(current, buyer1.snd)
    buyer1 := (next-stocks1, next-money1)

    // Buyer 2 buys under its policy (innermost handler wins)
    with buy-first
    val (next-stocks2, next-money2) = buy(current, buyer2.snd)
    buyer2 := (next-stocks2, next-money2)

  val final-cash1 = sell(current, buyer1.fst, buyer1.snd)
  buyer1 := (buyer1.fst.map(fn(_) { 0 }), final-cash1)

  val final-cash2 = sell(current, buyer2.fst, buyer2.snd)
  buyer2 := (buyer2.fst.map(fn(_) { 0 }), final-cash2)

  println(buyer1.snd)
  println(buyer2.snd)

