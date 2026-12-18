# Introduction

Values in Lean never change.
So when a computation needs a value that changes as it goes, such as a counter, it has to pass the current value along by hand.

```lean
def labelTwo (a b : String) (counter : Nat) : List String × Nat :=
  let first := s!"{a}{counter}"
  let second := s!"{b}{counter + 1}"
  ([first, second], counter + 2)
```

This is easy to get wrong: one forgotten `+ 1`, and two labels share a number.
The `StateM` monad passes the value along for you.

## `StateM`

`StateM σ α` is a computation that can read and change a state of type `σ`, and produces a value of type `α`.
Inside its `do` blocks:

- `get` returns the current state,
- `set s` replaces the state with `s`,
- `modify f` applies `f` to the state.

```lean
def counterLabel (name : String) : StateM Nat String := do
  let n ← get
  set (n + 1)
  return s!"{name}{n}"
```

`getModify f` does the first two steps at once: it changes the state with `f`, and returns the old state.

```lean
def nextNumber : StateM Nat Nat := getModify (· + 1)
```

## Running a computation

A `StateM` computation does nothing on its own: it needs a starting state.
`run` takes the starting state, and returns the value together with the final state.
`run'` returns only the value.

```lean
#eval (counterLabel "box").run 7               -- ("box7", 8)
#eval (counterLabel "box").run' 7              -- "box7"
#eval (modify (· * 2) : StateM Nat Unit).run 4 -- ((), 8)
```

To use the pair in ordinary code, you can unwrap the result with `Id.run`.

```lean
def firstLabel : String := (Id.run ((counterLabel "box").run 1)).1

#eval firstLabel -- "box1"
```

## Combining steps

Each step sees the state left by the previous one, so the numbers never repeat.

```lean
def labelBoth (a b : String) : StateM Nat (List String) := do
  let first ← counterLabel a
  let second ← counterLabel b
  return [first, second]

#eval (labelBoth "box" "bag").run 1 -- (["box1", "bag2"], 3)
```

Loops and `mapM` work too.

```lean
#eval (["box", "bag", "tin"].mapM counterLabel).run 1 -- (["box1", "bag2", "tin3"], 4)
```
