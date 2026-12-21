# About

Values in Lean never change.
A list stays the list that it is, and "adding" an element gives a new list.
Even `let mut` does not change a value: it only lets one name stand for a new value, inside one `do` block.

Most of the time, that is a strength, because nothing can change behind your back.
But some programs have a piece of state that many parts must see and update: the score of a game, a counter of visitors, the balance of an account.
Passing such a value into every function, and its new version back out of every function, soon gets tiring.

A **mutable reference**, or **ref** for short, is the tool for that.
Picture a box with a label on it.
The box holds one value at a time, anyone who knows the label can look inside, and anyone can replace what is in it.
Looking and replacing are things that a program does, so they are `IO` actions.

## Creating, reading and writing

`IO.mkRef` creates a ref, with a first value to put in the box.
Its type is `IO.Ref α`, where `α` is the type of the value.
`get` reads the value, and `set` replaces it.

```lean
def firstSteps : IO Nat := do
  let counter ← IO.mkRef 10
  counter.set 12
  counter.get

#eval firstSteps -- 12
```

Line by line: the box is created with `10` in it, the `10` is replaced by `12`, and the last line reads what is in the box now.

Note the arrow in `let counter ← IO.mkRef 10`.
Creating a box is an action, so its result is bound with `←`, and not with `:=`.
The name `counter` stands for the box, and never for the number inside.

## Changing the value

Very often, the new value depends on the old one: one more, twice as much.
`modify` takes a function, applies it to the value in the box, and puts the result back.

```lean
def twoSteps : IO Nat := do
  let counter ← IO.mkRef 10
  counter.modify (· + 1)
  counter.modify (· * 2)
  counter.get

#eval twoSteps -- 22
```

Sometimes a change should also report something.
Taking the first item off a list is such a case: the list in the box gets shorter, and the caller wants the item that was taken.

`modifyGet` changes the value and gives an answer in one step.
Its function returns a pair: the answer first, and the new value for the box second.

```lean
-- Takes the first item of the list in a ref, and leaves the rest.
def takeFirst (items : IO.Ref (List String)) : IO (Option String) :=
  items.modifyGet fun list =>
    match list with
    | [] => (none, [])
    | first :: rest => (some first, rest)

def takeTwo : IO (Option String × Option String × List String) := do
  let items ← IO.mkRef ["rope", "lamp", "chalk"]
  let first ← takeFirst items
  let second ← takeFirst items
  return (first, second, ← items.get)

#eval takeTwo -- (some "rope", some "lamp", ["chalk"])
```

`swap` is the simplest of the three: it puts in a new value, and returns the old one.

| Operation   | Puts in the box                           | Returns        |
| ----------- | ----------------------------------------- | -------------- |
| `get`       | nothing new                               | the value      |
| `set`       | the value that you give                   | nothing        |
| `modify`    | the result of a function on the old value | nothing        |
| `modifyGet` | the second part of the function's result  | the first part |
| `swap`      | the value that you give                   | the old value  |

## Sharing a ref

A ref is itself a value: it can be passed to a function, or stored in a structure.
What is passed is the label of the box, and not a copy of its content.
So everyone who holds the ref reads and writes the same box.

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

`bump` changed a box that `bumpTwice` created, and `bumpTwice` sees the change.
A `let mut` variable cannot do this.
A function that receives it receives its value at that moment, and has no way to give the caller's name a new one.

A ref in a structure works in the same way.

```lean
structure Account where
  owner : String
  balance : IO.Ref Int

def Account.deposit (account : Account) (amount : Int) : IO Unit :=
  account.balance.modify (· + amount)
```

The structure itself never changes: it always holds the same owner, and the same box.
What changes is the value inside the box.

## Actions that remember

A function can create a ref, and return an action that uses it.
The action keeps the ref for itself, although nothing else in the program can reach it any more.

```lean
def makeTicket : IO (IO String) := do
  let last ← IO.mkRef 0
  return do
    last.modify (· + 1)
    return s!"ticket {← last.get}"
```

The type `IO (IO String)` reads from the outside in: `makeTicket` is an action that returns an action.
Running `makeTicket` builds a ticket machine, with a counter inside.
Running the machine prints the next ticket.

```lean
def tickets : IO (List String) := do
  let next ← makeTicket
  let first ← next
  let second ← next
  let other ← makeTicket
  let third ← other
  return [first, second, third]

#eval tickets -- ["ticket 1", "ticket 2", "ticket 1"]
```

`next` is one machine, and it gives a different result each time it runs.
`other` is a second machine: every call of `makeTicket` creates a box of its own, so `other` starts at `1` again.

## When to use a ref

Most code does not need one.
A function that takes values and returns values is easier to read and to test, because its result depends on its arguments alone.
`let mut` covers what a single function has to keep track of.

Use a ref when a value must be shared between parts of a program, or must outlive the function that made it.

## Two names, one box

Giving a ref a second name does not copy it.
To get a box of its own, a program must create one, with the value that it reads from the first.

```lean
def twoNames : IO (Nat × Nat) := do
  let first ← IO.mkRef 1
  let alias := first
  alias.set 5
  let copy ← IO.mkRef (← first.get)
  copy.set 9
  return (← first.get, ← copy.get)

#eval twoNames -- (5, 9)
```

`alias` and `first` are the same box, so the `5` shows through both names.
`copy` is a new box that started with the same value, and its `9` stays there.

If you come from Python or Java, this is how every list and every object behaves there.
In Lean, only refs do, and the type `IO.Ref` tells you where to expect it.

`ptrEq` tells whether two refs are the same box, whatever they hold.

```lean
def sameBox : IO (Bool × Bool) := do
  let a ← IO.mkRef 1
  let b ← IO.mkRef 1
  return (← a.ptrEq a, ← a.ptrEq b)

#eval sameBox -- (true, false)
```

## Reading and writing in two steps

`modify` and `modifyGet` do their whole work in one step.
A `get` followed by a `set` is two steps, and something else may happen between them.

In a program that does one thing at a time, that is harmless.
When several tasks share a ref, as in the `concurrency` concept, another task may change the box between the two steps, and its change is then overwritten.
So prefer `modify` and `modifyGet` whenever the new value depends on the old one.

## A ref inside a pure function

Sometimes an algorithm is easiest to write with a box, and yet nothing of the box is visible from outside: the function takes values and returns a value.
The monad `ST` is for that case.
It has refs, like `IO`, but no other effects, and `runST` runs such a computation and returns its result as a plain value.

```lean
def sumWithRef (xs : List Nat) : Nat := runST fun σ => do
  let total : ST.Ref σ Nat ← ST.mkRef 0
  for x in xs do
    total.modify (· + x)
  total.get

#eval sumWithRef [1, 2, 3] -- 6
```

`sumWithRef` is a pure function: its type has no `IO` in it.
The parameter `σ` ties the ref to this one run, and the type checker uses it to make sure that the ref cannot leave `runST`.
In fact, `IO.Ref α` is an `ST.Ref` whose `σ` stands for the real world.

## Ref, `let mut` or state monad

| Tool       | Who can see the change                           | Needs `IO` |
| ---------- | ------------------------------------------------ | ---------- |
| `let mut`  | the rest of one `do` block                       | no         |
| `StateM σ` | every function that runs in the same state monad | no         |
| `ST.Ref`   | whoever holds the ref, inside one `runST`        | no         |
| `IO.Ref`   | whoever holds the ref, anywhere in the program   | yes        |

The further down the table, the more freedom, and the less the types say about who changes what.
