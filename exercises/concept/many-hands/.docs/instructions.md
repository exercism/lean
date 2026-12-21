# Instructions

The inner vault holds more instruments than Sefa can tag alone, so all four of you tag now, each along a row of shelves, and all at the same time.
There is still only one brass stamp, and only one ledger for the finds, and both pass from hand to hand faster than anyone can watch.
Whatever is shared has to work with many hands on it.

## 1. Press the stamp

Define `stampTag`, a function that takes a ref with the number of the next tag.
It returns an action that returns that number, and moves the stamp on by one.
Tasks that press the stamp at the same time never get the same number.

```lean
def twoTags : IO (Nat × Nat × Nat) := do
  let stamp ← IO.mkRef 41
  let first ← stampTag stamp
  let second ← stampTag stamp
  return (first, second, ← stamp.get)

#eval twoTags -- (41, 42, 43)
```

## 2. Claim a row

A peg hangs at the head of every row of shelves: a ref with the name of the one who works on that row, or `none` while the row is free.

Define `claim`, a function with two parameters:

1. the peg of a row,
2. a name.

It returns an action that hangs the name on the peg and returns `true` if the row is free.
If the row is taken, it leaves the peg as it is and returns `false`.
Of several tasks that claim a free row at the same time, exactly one gets it.

```lean
def twoClaims : IO (Bool × Bool × Option String) := do
  let peg ← IO.mkRef none
  let first ← claim peg "Tobin"
  let second ← claim peg "Brann"
  return (first, second, ← peg.get)

#eval twoClaims -- (true, false, some "Tobin")
```

## 3. Enter a find

The exercise file already defines the ledger:

```lean
structure Ledger where
  nextTag : Nat
  lines : Nat
  entries : List (Nat × String)
  deriving Repr
```

`nextTag` is the number of the next tag, `lines` is the number of lines that are still free, and `entries` holds the tag and the name of every find, in the order in which they were entered.

Define `enter`, a function with two parameters:

1. a mutex with a ledger,
2. the name of a find.

It returns an action.
If the ledger has no free line, the action changes nothing and returns `none`.
Otherwise, the find gets the next tag: the action adds the tag and the find at the end of the entries, uses up one line, moves the next tag on by one, and returns the tag in a `some`.
Tasks that enter finds at the same time never get the same tag, and never lose an entry.

```lean
def twoFinds : IO (Option Nat × Option Nat × Ledger) := do
  let ledger ← Std.Mutex.new { nextTag := 7, lines := 1, entries := [] }
  let first ← enter ledger "sextant"
  let second ← enter ledger "sundial"
  return (first, second, ← ledger.atomically get)

#eval twoFinds
-- (some 7, none, { nextTag := 8, lines := 0, entries := [(7, "sextant")] })
```

## 4. Work a shift

Define `workShift`, a function with two parameters:

1. a mutex with a ledger,
2. a list with the finds of every member of the crew: each member has a list of names, in the order in which that member comes to them.

It returns an action in which every member works in a task of their own, all at the same time, and enters their finds one by one.
Once everyone has finished, the action returns the number of finds that got a tag.

```lean
def shortShift : IO (Nat × Nat) := do
  let ledger ← Std.Mutex.new { nextTag := 1, lines := 3, entries := [] }
  let tagged ← workShift ledger [["lens", "dial"], ["key", "gear"]]
  return (tagged, (← ledger.atomically get).nextTag)

#eval shortShift -- (3, 4)
```
