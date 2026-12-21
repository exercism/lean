# About

A recursive function calls itself, and a recursive type contains itself.
Sometimes the recursion takes a detour: one function calls a second one, which calls the first one again.
Or one type contains a second type, which contains the first one again.

This is called **mutual recursion**, and it shows up whenever data has layers of two kinds.
A folder holds files and folders.
A sentence holds phrases, and a phrase may hold a whole sentence in brackets.

## Functions that call each other

Lean reads a file from top to bottom, so a function can only call functions that are defined above it.
That is a problem for two functions that call each other: whichever comes first would use a name that Lean has not seen yet.

A `mutual` block solves it.
Everything between `mutual` and `end` is declared together, so each function may call the others.

```lean
mutual
  def isEven : Nat → Bool
    | 0 => true
    | n + 1 => isOdd n

  def isOdd : Nat → Bool
    | 0 => false
    | n + 1 => isEven n
end

#eval isEven 10 -- true
#eval isOdd 10  -- false
```

The two functions say: `0` is even and not odd, and a larger number is even when the number before it is odd, and the other way around.

Here is `isEven 3`, one call at a time:

| Call       | Case    | Becomes    |
| ---------- | ------- | ---------- |
| `isEven 3` | `n + 1` | `isOdd 2`  |
| `isOdd 2`  | `n + 1` | `isEven 1` |
| `isEven 1` | `n + 1` | `isOdd 0`  |
| `isOdd 0`  | `0`     | `false`    |

The calls bounce between the two functions, and the number goes down by one each time, until a base case answers.

Lean still checks that the recursion ends.
It looks at the functions of the block together: every call, to either function, is on a smaller number, so no chain of calls can go on for ever.

## Nested types

Before two types refer to each other, look at a smaller step: a type that contains itself inside another type, such as a list.

A binary tree has exactly two branches at each node.
A family tree, or the folders on a disk, need more freedom: a node may have any number of children.
The natural way to say that is "a node has a list of trees".

```lean
inductive Tree where
  | node (label : String) (children : List Tree)

def family : Tree :=
  .node "Ada" [.node "Ben" [], .node "Cy" [.node "Dee" []]]
```

`Tree` appears inside `List`, inside its own definition, which is why this is called a **nested** type.
There is no constructor for an empty tree.
A node whose list of children is `[]` is where the tree ends: `Ben` and `Dee` have no children.

A function on such a tree has to visit every child, and the children are in a list.
So it calls itself through the list functions that you know.

```lean
def Tree.size : Tree → Nat
  | .node _ children => 1 + (children.map Tree.size).sum

#eval family.size -- 4
```

Read the body from the inside: `children.map Tree.size` computes the size of every child, `sum` adds those sizes up, and `1` counts the node itself.
For `Cy`, the children are `[Dee]`, their sizes are `[1]`, and the answer is `2`.

`flatMap` is useful when every child gives a list.
It applies the function to every element, and joins the lists that come back into one.

```lean
def Tree.labels : Tree → List String
  | .node label children => label :: children.flatMap Tree.labels

#eval family.labels -- ["Ada", "Ben", "Cy", "Dee"]
```

Lean accepts both functions without help.
It sees that `map` and `flatMap` only pass children of the node to the function, and a child is a smaller tree.

## Types that refer to each other

Types that refer to each other go in a `mutual` block too, for the same reason as functions: neither can come first.

A folder holds entries, and an entry is either a file or another folder.

```lean
mutual
  inductive Folder where
    | mk (name : String) (entries : List Entry)

  inductive Entry where
    | file (name : String) (size : Nat)
    | folder (inner : Folder)
end

def notes : Folder :=
  .mk "notes" [.file "todo" 3, .folder (.mk "maps" [.file "marsh" 40, .file "hills" 25])]
```

`Folder` mentions `Entry`, and `Entry` mentions `Folder`.
The value `notes` is a folder with two entries: a file, and a folder with two files of its own.

## Functions on such types

A function on mutually recursive types follows the shape of the types.
There is one function for each type, each handles the constructors of its own type, and they call each other where the types refer to each other.

```lean
mutual
  def Folder.size : Folder → Nat
    | .mk _ entries => (entries.map Entry.size).sum

  def Entry.size : Entry → Nat
    | .file _ size => size
    | .folder inner => inner.size
end

#eval notes.size -- 68
```

A folder does not know what its entries are, so it asks each entry for its size.
An entry that is a file answers at once.
An entry that is a folder passes the question back to `Folder.size`.

~~~~exercism/note
When you write such a pair, start from the types.
Write one function for each type, with one case for each constructor, and let every case trust the other function to do its part, as you trust the recursive call in ordinary recursion.
~~~~

## Where mutual types come from: languages

The classic use of mutually recursive types is the syntax of a language.
In a small language, an expression may contain a block, and a block is a sequence of expressions.

```lean
mutual
  inductive Expr where
    | num (n : Nat)
    | add (a b : Expr)
    | block (b : Block)

  inductive Block where
    | done (result : Expr)
    | step (ignored : Expr) (rest : Block)
end

mutual
  def Expr.eval : Expr → Nat
    | .num n => n
    | .add a b => a.eval + b.eval
    | .block b => b.eval

  def Block.eval : Block → Nat
    | .done result => result.eval
    | .step _ rest => rest.eval
end

#eval (Expr.add (.num 1) (.block (.step (.num 9) (.done (.num 2))))).eval -- 3
```

A block evaluates to its last expression, so the `9` is ignored.
Lean's own syntax is described by types of this kind, only larger.

## A helper for the list

A function on a nested type can also walk the list of children itself, with a second function in a `mutual` block, where the first one used `map`.

```lean
mutual
  def Tree.count : Tree → Nat
    | .node _ children => 1 + countAll children

  def countAll : List Tree → Nat
    | [] => 0
    | tree :: rest => tree.count + countAll rest
end

#eval family.count -- 4
```

This is longer than `Tree.size`, but it shows what `map` was doing, and it is the way out when Lean cannot see through a library function.

## Termination

Inside a `mutual` block, Lean first tries structural recursion: every call must be on a part of the argument.
When some call is not, each function can name a measure with `termination_by`, as in the `termination` concept, and every call in the block must make the measure smaller.

```lean
mutual
  def ping : Nat → Nat
    | 0 => 0
    | n + 1 => pong n + 1
  termination_by n => n

  def pong : Nat → Nat
    | 0 => 0
    | n + 1 => ping (n / 2) + 1
  termination_by n => n
end

#eval ping 10 -- 5
```

`pong` calls `ping` on `n / 2`, which is not a part of `n + 1`, so the measures are needed here.

## One function or two

Mutual recursion is never the only way.
`isEven` can be a single function that flips its answer, with no partner at all.

```lean
def isEven' : Nat → Bool
  | 0 => true
  | n + 1 => !isEven' n

#eval isEven' 10 -- true
```

Choose the `mutual` block when the problem itself has two kinds of things, as folders and entries do.
The code then reads like the description of the data.
