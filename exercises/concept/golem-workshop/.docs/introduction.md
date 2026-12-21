# Introduction

Each monad that you have seen adds one ability to plain code, called an **effect**.
`Except` can fail, `StateM` keeps a state, and `IO` talks to the world.

Real programs need several at once.
A workshop that builds from a stock of parts keeps a state, the stock, and can fail, when a part has run out.
Neither `Except` nor `StateM` can do both.

One way out would be a new monad for every combination, written by hand.
Lean offers something better: building blocks that stack.
A **monad transformer** takes a monad and returns a new monad that has one more effect.

## Transformers

Most monads have a transformer version, whose name ends in `T`.
It takes one more parameter than the plain monad: the monad that it is stacked on.

| transformer   | adds                              |
| ------------- | --------------------------------- |
| `ExceptT ε m` | failing with an error of type `ε` |
| `StateT σ m`  | a state of type `σ`               |
| `ReaderT ρ m` | a read-only value of type `ρ`     |

In each row, `m` is the monad underneath, and it keeps all its abilities.
So `StateT Nat IO` is `IO` with a `Nat` state added, and `ExceptT String (StateM Nat)` is a `Nat` state with failure added.

## Errors and state together

Take a budget that can be spent, but not overspent.
The budget is a state, and overspending is an error.
An `abbrev` gives the stack a short name.

```lean
abbrev Counter := ExceptT String (StateM Nat)

def spend (amount : Nat) : Counter Unit := do
  let budget ← get
  if amount > budget then throw s!"cannot spend {amount}"
  set (budget - amount)
```

The `do` block uses `get` and `set` from the state layer, and `throw` from the error layer, side by side.
Lean finds the layer that provides each operation, and passes the operation through the layers above it.
This is called **lifting**, and you do not have to write anything for it.

## Running a stack

A stack is run one layer at a time, from the outside in.
For `Counter`, the outer layer is `ExceptT` and the inner one is `StateM`, so the first `run` is for the errors and the second takes the starting state.

```lean
#eval (spend 3).run.run 10  -- (Except.ok (), 7)
#eval (spend 30).run.run 10 -- (Except.error "cannot spend 30", 10)
```

The result is a pair: an `Except`, which says whether the computation failed, and the final state.

In a `do` block written on one line, `;` separates the steps.

```lean
#eval (do spend 3; spend 30 : Counter Unit).run.run 10 -- (Except.error "cannot spend 30", 7)
```

Look at the state in the last result: `7`.
The second step failed, and the change that the first step made is still there.

As with `StateM`, `Id.run` unwraps the pair for use in ordinary code.

```lean
def afterShopping : Except String Unit × Nat :=
  Id.run ((do spend 3; spend 4 : Counter Unit).run.run 10)

#eval afterShopping -- (Except.ok (), 3)
```

## The order of the layers

Is the state kept when an error happens, or lost?
The order of the layers decides, and you can read the answer from the type of the result.

| stack                         | result of running it      | after an error…   |
| ----------------------------- | ------------------------- | ----------------- |
| `ExceptT String (StateM Nat)` | `Except String α × Nat`   | the state is kept |
| `StateT Nat (Except String)`  | `Except String (α × Nat)` | the state is lost |

In the first row, the pair is on the outside: there is always a final state, next to a result that may be an error.
In the second, the `Except` is on the outside: an error is all that comes back.

Neither order is the right one.
A workshop that has used a part has used it, even if the build fails later, so its stock should be kept.
A transaction that fails halfway should leave no trace, so its state should be lost.
