# Introduction

Each monad you have seen adds one effect: `Except` can fail, `StateM` keeps a state, `IO` talks to the world.
Real programs often need several effects at once.
Monad transformers build a monad with several effects, by stacking one effect on top of another monad.

## Transformers

Most monads have a transformer version, whose name ends in `T`, and whose last parameter is the monad below it:

| Transformer     | Adds                               |
| --------------- | ---------------------------------- |
| `ExceptT ε m`   | failing with an error of type `ε`  |
| `StateT σ m`    | a state of type `σ`                |
| `ReaderT ρ m`   | a read-only value of type `ρ`      |

In fact, `StateM σ` is `StateT σ Id`: a state on top of the monad with no effects.

## Errors and state together

`ExceptT String (StateM Nat)` can both fail and keep a `Nat` state.
An `abbrev` gives such a stack a short name.

```lean
abbrev Counter := ExceptT String (StateM Nat)

def spend (amount : Nat) : Counter Unit := do
  let budget ← get
  if amount > budget then throw s!"cannot spend {amount}"
  set (budget - amount)
```

`get`, `set` and `throw` all work directly: Lean lifts each of them to the layer that provides it.

To run the stack, run each layer, from the outside in: first the `ExceptT`, then the `StateM`.

```lean
#eval (spend 3).run.run 10 -- (Except.ok (), 7)
#eval (spend 30).run.run 10 -- (Except.error "cannot spend 30", 10)
```

Here the final state is returned even after an error, and changes made before the error are kept.
This is because the error layer, `ExceptT`, is on top of the state layer: an error stops the computation, but the state below it stays. The order of the layers decides this.
With `StateT Nat (Except String)`, the same program returns only `Except.error "cannot spend 30"`, and the state is lost.

In a `do` block written on one line, `;` separates the steps.

```lean
#eval (do spend 3; spend 30 : Counter Unit).run.run 10 -- (Except.error "cannot spend 30", 7)
```

## State on top of `IO`

`StateT σ IO` keeps a state while doing input and output.

```lean
def countdown : StateT Nat IO Unit := do
  while (← get) > 0 do
    IO.println s!"{← get}..."
    modify (· - 1)

#eval countdown.run 3
-- 3...
-- 2...
-- 1...
-- ((), 0)
```

`IO.println` is an `IO` action, and Lean lifts it into `StateT Nat IO` automatically.

## Configuration with `ReaderT`

`ReaderT ρ m` gives every step access to a value that never changes, such as settings.
`read` returns it.

```lean
def greeting : ReaderT String Id String := do
  return s!"Hello, {← read}!"

#eval greeting.run "Ada" -- "Hello, Ada!"
```
