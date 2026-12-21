# Introduction

A recursive function calls itself, and a recursive type contains itself.
Sometimes the recursion takes a detour: one function calls another, which calls the first one again, or one type contains another, which contains the first one.
This is called mutual recursion.

## Mutually recursive functions

Lean reads a file from top to bottom, so a function can only call the functions that are defined above it.
Two functions that call each other cannot both come first.
A `mutual` block declares them together, and it ends with `end`.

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

`isEven 2` asks `isOdd 1`, which asks `isEven 0`, which is the base case.
Lean checks that the functions of the block end when they are taken together: every call, to either function, is on a smaller number.

## Nested types

A recursive type can contain itself inside another type, such as a list.
A binary tree has exactly two branches at each node.
This tree has a list of them, so a node can have any number of children:

```lean
inductive Tree where
  | node (label : String) (children : List Tree)

def family : Tree :=
  .node "Ada" [.node "Ben" [], .node "Cy" [.node "Dee" []]]
```

There is no constructor for an empty tree: a node whose list of children is `[]` is where the tree ends.

A function on such a tree calls itself on every child, with the list functions that you know.

```lean
def Tree.size : Tree → Nat
  | .node _ children => 1 + (children.map Tree.size).sum

def Tree.labels : Tree → List String
  | .node label children => label :: children.flatMap Tree.labels

#eval family.size   -- 4
#eval family.labels -- ["Ada", "Ben", "Cy", "Dee"]
```

`flatMap` applies a function that returns a list to every element, and joins the results into one list.
Lean still checks that the recursion ends: it sees that `map` and `flatMap` only pass children of the node to the function.

## Mutually recursive types

Types that refer to each other are declared in a `mutual` block too.
A folder holds entries, and an entry is either a file or another folder:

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

## Functions on mutually recursive types

Functions on such types follow the shape of the types: there is one function for each type, and the functions call each other.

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

Each function handles the constructors of its own type, and leaves the other type to the other function.
