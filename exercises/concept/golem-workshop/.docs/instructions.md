# Instructions

The vault has one more door, and this one has no lock: it is a slab that ten people could not lift.
Beside it is a workshop, with bins of brass heads, arms and wheels, and the plans of two golems on its wall.
The Builders did not lift their doors themselves, and the parts come from a stock that can run out.

```lean
inductive Part where
  | head
  | arm
  | wheel
  deriving Repr

structure Stock where
  heads : Nat
  arms : Nat
  wheels : Nat
  deriving Repr, BEq

inductive Model where
  | scout
  | lifter
  deriving Repr

abbrev Workshop := ExceptT String (StateM Stock)
```

A `Workshop` computation can change the stock, and can fail with an error message.
`.run.run` runs it on a stock, and returns its result together with the stock that is left.
The examples below use these stocks:

```lean
def armsOnly : Stock := { heads := 1, arms := 2, wheels := 0 }
def scoutKit : Stock := { heads := 1, arms := 0, wheels := 3 }
def lifterKit : Stock := { heads := 1, arms := 1, wheels := 2 }
```

## 1. Take a part

Define `takePart`, a function that takes a part.
It returns a `Workshop` computation that removes one of that part from the stock.
If there is none left, it fails with the error `"out of heads"`, `"out of arms"` or `"out of wheels"`.

```lean
#eval (takePart .arm).run.run armsOnly
-- (Except.ok (), { heads := 1, arms := 1, wheels := 0 })
#eval (takePart .wheel).run.run armsOnly
-- (Except.error "out of wheels", { heads := 1, arms := 2, wheels := 0 })
```

## 2. Build a golem

Each model needs these parts, taken from the stock in this order:

| Model    | Parts                        |
| -------- | ---------------------------- |
| `scout`  | 1 head, 3 wheels             |
| `lifter` | 1 head, 2 arms, 2 wheels     |

Define `buildGolem`, a function that takes a model.
It returns a `Workshop` computation that takes the parts of the model from the stock, one by one, in the order of the table.
It stops at the first missing part, and returns the name of the model followed by `" built"` otherwise.

```lean
#eval (buildGolem .scout).run.run scoutKit
-- (Except.ok "scout built", { heads := 0, arms := 0, wheels := 0 })
#eval (buildGolem .lifter).run.run lifterKit
-- (Except.error "out of arms", { heads := 0, arms := 0, wheels := 2 })
```

The second example shows that the parts taken before the failure stay out of the stock.

## 3. Build all the golems

Define `buildAll`, a pure function with two parameters:

1. a list of the models to build, in order,
2. the stock at the start.

It builds the golems in order, and stops at the first failure.
It returns the number of golems built, or the first error, together with the stock that is left.

```lean
#eval buildAll [.scout, .scout] { heads := 2, arms := 0, wheels := 6 }
-- (Except.ok 2, { heads := 0, arms := 0, wheels := 0 })
#eval buildAll [.scout, .lifter] { heads := 2, arms := 1, wheels := 5 }
-- (Except.error "out of arms", { heads := 0, arms := 0, wheels := 2 })
```
