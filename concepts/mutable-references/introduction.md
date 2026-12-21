# Introduction

Values in Lean never change, and `let mut` only gives a new value to a name inside one `do` block.
Some programs need more than that: a counter that several functions advance, or a balance that every part of the program sees.
A mutable reference, or ref for short, is a cell that holds a value, and `IO` actions read and replace what is in it.

## Creating, reading and writing

`IO.mkRef` creates a ref with a first value.
Its type is `IO.Ref α`, where `α` is the type of the value.
`get` reads the value, and `set` replaces it.

```lean
def firstSteps : IO Nat := do
  let counter ← IO.mkRef 10
  counter.set 12
  counter.get

#eval firstSteps -- 12
```

## Changing the value

`modify` replaces the value with the result of a function on it.

```lean
def twoSteps : IO Nat := do
  let counter ← IO.mkRef 10
  counter.modify (· + 1)
  counter.modify (· * 2)
  counter.get

#eval twoSteps -- 22
```

`modifyGet` changes the value and gives an answer in one step.
Its function returns a pair: the answer first, and the new value second.

```lean
-- Takes the first item of the list in a ref, and leaves the rest.
def takeFirst (items : IO.Ref (List String)) : IO (Option String) :=
  items.modifyGet fun list =>
    match list with
    | [] => (none, [])
    | first :: rest => (some first, rest)
```

`swap` puts in a new value, and returns the old one.

## Sharing a ref

A ref is itself a value: it can be passed to a function, or stored in a structure.
Everyone who holds the ref reads and writes the same cell.

```lean
def bump (counter : IO.Ref Nat) : IO Unit :=
  counter.modify (· + 1)

def bumpTwice : IO Nat := do
  let counter ← IO.mkRef 0
  bump counter
  bump counter
  counter.get

#eval bumpTwice -- 2
```

A `let mut` variable cannot do this.
A function that receives it receives its value, and cannot give the name a new one.

```lean
structure Account where
  owner : String
  balance : IO.Ref Int

def Account.deposit (account : Account) (amount : Int) : IO Unit :=
  account.balance.modify (· + amount)
```

The structure never changes: it always holds the same ref.
What changes is the value in the cell.

## Actions that remember

A function can create a ref, and return an action that uses it.
The action keeps the ref, although nothing else can reach it any more.

```lean
def makeTicket : IO (IO String) := do
  let last ← IO.mkRef 0
  return do
    last.modify (· + 1)
    return s!"ticket {← last.get}"

def tickets : IO (List String) := do
  let next ← makeTicket
  let first ← next
  let second ← next
  let other ← makeTicket
  let third ← other
  return [first, second, third]

#eval tickets -- ["ticket 1", "ticket 2", "ticket 1"]
```

`next` is an action that gives a different result each time it runs.
Every call of `makeTicket` creates a ref of its own, so `other` starts at `1` again.

## When to use a ref

Most code does not need one.
A function that takes values and returns values is easier to test, and `let mut` covers what a single function has to keep track of.
Use a ref when a value must be shared between parts of a program, or must outlive the function that made it.
