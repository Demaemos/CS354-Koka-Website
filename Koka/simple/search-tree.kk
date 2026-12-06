/*
  Koka Example: A Binary Search Tree
  Author: Roberto Jones

  Builds a binary search tree from a list of numbers, then
  prints it in order, its height, and looks up two values.

  New ideas:
    - Defining our own algebraic data type with `type`
      (two constructors: Leaf and Node)
    - Recursion with `match` on our own constructors
    - Building the tree with `foldl` instead of a loop
    - Every function here is pure: Koka infers the `total` effect
*/

// A tree is either empty (Leaf) or a Node with two subtrees
type tree
  Leaf
  Node(left : tree, value : int, right : tree)

// Insert x, keeping smaller values on the left (duplicates are ignored)
fun tree-insert(t : tree, x : int) : tree
  match t
    Leaf -> Node(Leaf, x, Leaf)
    Node(l, v, r) ->
      if x < v then Node(tree-insert(l, x), v, r)
      elif x > v then Node(l, v, tree-insert(r, x))
      else t

// Is x in the tree? Only one branch is searched at each step.
fun tree-has(t : tree, x : int) : bool
  match t
    Leaf -> False
    Node(l, v, r) ->
      if x < v then tree-has(l, x)
      elif x > v then tree-has(r, x)
      else True

// In-order traversal: left subtree, value, right subtree (sorted)
fun in-order(t : tree) : list<int>
  match t
    Leaf -> []
    Node(l, v, r) -> in-order(l) ++ [v] ++ in-order(r)

// Number of levels in the tree
fun tree-height(t : tree) : int
  match t
    Leaf -> 0
    Node(l, _, r) -> 1 + max(tree-height(l), tree-height(r))

pub fun main()
  val numbers = [50, 30, 70, 20, 40, 60, 80, 30]
  val t = numbers.foldl(Leaf, tree-insert)
  println("Input:    " ++ numbers.show)
  println("In order: " ++ t.in-order.show)
  println("Height:   " ++ t.tree-height.show)
  println("Has 60?   " ++ t.tree-has(60).show)
  println("Has 65?   " ++ t.tree-has(65).show)
