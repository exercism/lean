# Introduction

A family tree, the folders on a disk, the parts of an arithmetic expression: some data contains smaller data of the same kind.
A folder holds folders, which hold folders.
No structure with a fixed number of fields can describe that, because nobody knows in advance how deep it goes.

A **recursive type** can.
It is an inductive type in which a constructor takes values of the type that is being defined.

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

The definition mentions `Tree α` inside itself, and that is fine, because one constructor, `leaf`, does not.
Every tree is built up from leaves in a finite number of steps.

Here is `small` as a picture.
The dots are leaves.

```text
      2
     / \
    1   3
   / \ / \
  .  . .  .
```

A list has the same kind of definition: it is either empty, or an element followed by a smaller list.
A tree is a list that branches.

## Recursion over trees

Recursive data calls for recursive functions, and the function follows the shape of the type.
There is one case for each constructor, and one recursive call for each smaller tree inside.

```lean
def Tree.size : Tree α → Nat
  | .leaf => 0
  | .node left _ right => left.size + 1 + right.size

#eval small.size -- 3
```

Trust the recursive calls, as with lists.
Assume that `left.size` and `right.size` are right.
A node then has the values of the left branch, its own value, and those of the right branch.

Following the calls by hand quickly becomes a maze, because each call makes two more.
That is why the habit of trusting the recursive call matters more here than it did for lists.

Lean accepts these definitions at once, because every recursive call is on a part of the original tree.

A function can collect the values of a tree, and the order of the pieces decides the order of the result.

```lean
def Tree.toList : Tree α → List α
  | .leaf => []
  | .node left value right => left.toList ++ [value] ++ right.toList

#eval small.toList -- [1, 2, 3]
```

A function can also build a new tree with the same shape.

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

The tree needs no parentheses and no rules of precedence: its shape says which operation comes first.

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

This is why recursion on numbers and on lists has the shape that it has: one case for each constructor, and a recursive call for the smaller value inside.
A function on your own recursive type is written in the same way, and Lean accepts it for the same reason.
