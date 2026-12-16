# Introduction

A constructor of an inductive type can take values of the type being defined.
Such a type is called recursive.
It can describe data of any size, such as trees.

## A binary tree

A binary tree is either empty, or a node with a value and two smaller trees, its left and right branches.

```lean
inductive Tree (α : Type) where
  | leaf
  | node (left : Tree α) (value : α) (right : Tree α)
  deriving Repr

def small : Tree Nat :=
  .node (.node .leaf 1 .leaf) 2 (.node .leaf 3 .leaf)
```

In fact, `List α` is defined in the same way: a list is either empty, or an element followed by a smaller list.

## Recursion over trees

Functions on a recursive type follow its shape.
There is one case per constructor, and a recursive call for each smaller tree.

```lean
def Tree.size : Tree α → Nat
  | .leaf => 0
  | .node left _ right => left.size + 1 + right.size

def Tree.toList : Tree α → List α
  | .leaf => []
  | .node left value right => left.toList ++ [value] ++ right.toList

#eval small.size   -- 3
#eval small.toList -- [1, 2, 3]
```

Lean accepts these definitions at once, because every recursive call is on a part of the original tree.

Functions can also build new trees with the same shape.

```lean
def Tree.map (f : α → β) : Tree α → Tree β
  | .leaf => .leaf
  | .node left value right => .node (left.map f) (f value) (right.map f)

#eval (small.map (· * 10)).toList -- [10, 20, 30]
```

## Expression trees

Recursive types are also how programs represent other programs.
A calculator can store an arithmetic expression as a tree, and evaluate it with a recursive function.

```lean
inductive Expr where
  | num (n : Int)
  | add (a b : Expr)
  | mul (a b : Expr)
  | neg (a : Expr)

def Expr.eval : Expr → Int
  | .num n => n
  | .add a b => a.eval + b.eval
  | .mul a b => a.eval * b.eval
  | .neg a => -a.eval

-- (2 + 3) * -4
#eval (Expr.mul (.add (.num 2) (.num 3)) (.neg (.num 4))).eval -- -20
```
