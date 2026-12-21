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

A list has the same shape: it is either empty, or an element followed by a smaller list.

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

## The types of the library

The types that you use every day are recursive types of the library, and nothing more.
Their definitions look like this:

```lean
namespace Sketch

inductive Nat where
  | zero
  | succ (n : Nat)

inductive List (α : Type) where
  | nil
  | cons (head : α) (tail : List α)

end Sketch
```

The usual notations are other spellings of these constructors: `0` is `Nat.zero`, `n + 1` is `Nat.succ n`, `[]` is `List.nil`, and `x :: rest` is `List.cons x rest`.

```lean
#eval Nat.succ (Nat.succ Nat.zero)       -- 2
#eval List.cons 1 (List.cons 2 List.nil) -- [1, 2]
```

This is why recursion on numbers and on lists has the shape it has: one case for each constructor, and a recursive call for the smaller value inside.
A function on your own recursive type is written in the same way, and Lean accepts it for the same reason.
