# About

Values in Lean never change.
So when a computation needs a value that changes as it goes, such as a counter, it has to pass the current value in, and the new value out, at every step.

```lean
def labelTwo (a b : String) (counter : Nat) : List String × Nat :=
  let first := s!"{a}{counter}"
  let second := s!"{b}{counter + 1}"
  ([first, second], counter + 2)

#eval labelTwo "box" "bag" 7 -- (["box7", "bag8"], 9)
```

Each label gets its own number, and the function returns the next free number with the labels.
This works, and it is easy to get wrong: one forgotten `+ 1`, and two labels share a number.
With ten steps in place of two, the bookkeeping would drown the logic.

Every step has the same shape: it takes the current counter, and returns a result together with the new counter.
The **state monad**, `StateM`, is that shape with the plumbing hidden.
Its `do` blocks pass the value along from one step to the next for you.

## `StateM`

`StateM σ α` is a computation that can read and change a **state** of type `σ`, and produces a value of type `α`.
A `StateM Nat String` works with a `Nat` state and produces a `String`.

Inside its `do` blocks, three operations reach the state:

| operation  | what it does to the state        | what it produces  |
| ---------- | -------------------------------- | ----------------- |
| `get`      | nothing                          | the current state |
| `set s`    | replaces it with `s`             | `()`              |
| `modify f` | replaces it with `f` of itself   | `()`              |

```lean
def counterLabel (name : String) : StateM Nat String := do
  let n ← get
  set (n + 1)
  return s!"{name}{n}"
```

The counter is not a parameter of `counterLabel`, and it is not in its result.
It travels behind the scenes: `get` asks for it, and `set` hands back a new one.

This looks like a mutable variable, and you may think of it as one while you write the block.
No value changes, though.
The block is still a pure function from the old state to a result and a new state.

`getModify f` reads and changes at once: it changes the state with `f`, and returns the old state.

```lean
def nextNumber : StateM Nat Nat := getModify (· + 1)
```

## Running a computation

A `StateM` computation does nothing on its own.
Like an `IO` action, it is a description of steps, and it needs a starting state to run.

`run` takes the starting state, and returns the value together with the final state.
`run'` returns only the value.

```lean
#eval (counterLabel "box").run 7  -- ("box7", 8)
#eval (counterLabel "box").run' 7 -- "box7"
#eval nextNumber.run 7            -- (7, 8)
```

To use the pair in ordinary code, unwrap the result with `Id.run`.

```lean
def firstLabel : String × Nat :=
  Id.run ((counterLabel "box").run 1)

#eval firstLabel -- ("box1", 2)
```

## Combining steps

Now the reward.
In a `do` block, each step sees the state that the previous one left, so the numbers never repeat, and no counter is passed by hand.

```lean
def labelBoth (a b : String) : StateM Nat (List String) := do
  let first ← counterLabel a
  let second ← counterLabel b
  return [first, second]

#eval (labelBoth "box" "bag").run 7 -- (["box7", "bag8"], 9)
```

Here is the state on its way through `(labelBoth "box" "bag").run 7`:

| step                 | state before | produces | state after |
| -------------------- | ------------ | -------- | ----------- |
| `counterLabel "box"` | `7`          | `"box7"` | `8`         |
| `counterLabel "bag"` | `8`          | `"bag8"` | `9`         |

Compare with `labelTwo` at the top: the result is the same, and the counter is gone from the code.

Loops and `mapM` work too, as in every `do` block.

```lean
#eval (["box", "bag", "tin"].mapM counterLabel).run 1 -- (["box1", "bag2", "tin3"], 4)
```

## What is underneath

There is no magic in `StateM`.
A `StateM σ α` is a function of type `σ → α × σ`: exactly the shape of `labelTwo`.
`get` is the function that returns the state as its result and leaves it alone, `set s` is the function that ignores the old state, and the `bind` of this monad feeds the state that one step returns into the next.

## A state with several parts

The state is one value, and a structure makes it hold as much as you need.
`modify` with a structure update changes one field.

```lean
structure Game where
  score : Nat
  lives : Nat
  deriving Repr

def hit : StateM Game Unit :=
  modify (fun game => { game with lives := game.lives - 1 })

def scorePoints (points : Nat) : StateM Game Unit :=
  modify (fun game => { game with score := game.score + points })

def round : StateM Game Nat := do
  scorePoints 10
  hit
  scorePoints 5
  return (← get).score

#eval round.run { score := 0, lives := 3 } -- (15, { score := 15, lives := 2 })
```

## `modifyGet`

`modifyGet` takes a function from the state to a pair of a result and a new state, and does both in one step.
`getModify f` is `modifyGet (fun s => (s, f s))`.

## State or `let mut`?

Inside one function, `let mut` is simpler.
`StateM` earns its keep when the state has to pass through several functions that call each other, because none of them has to mention it in its parameters.
