# Instructions

You are writing the software of a flight recorder for a small airline.
Every computation in the recorder produces a value, together with a log of what happened:

```lean
structure Logged (α : Type) where
  value : α
  log : List String
  deriving Repr, BEq
```

## 1. Write `pure` and `bind`

Define `Logged.pure`, a function that takes a value.
It returns that value with an empty log.

Define `Logged.bind`, a function with two parameters:

1. a logged value,
2. a function from a value to a logged value.

It applies the function to the value, and returns its result, with the first log followed by the second.

```lean
def double (n : Nat) : Logged Nat := { value := n * 2, log := ["doubled"] }

#eval (Logged.pure 7 : Logged Nat) -- { value := 7, log := [] }
#eval Logged.bind { value := 3, log := ["start"] } double
-- { value := 6, log := ["start", "doubled"] }
```

## 2. Make `Logged` a monad

Define an instance of `Monad` for `Logged`, using `Logged.pure` and `Logged.bind`.

```lean
#eval (do let x ← Logged.pure 2; return x + 1 : Logged Nat) -- { value := 3, log := [] }
```

## 3. Log a step

Define `logStep`, a function that takes a message.
It returns a logged value with nothing interesting as its value, `()`, and the message as its only log line.

```lean
#eval logStep "engines on" -- { value := (), log := ["engines on"] }
#eval logStep "doors closed" -- { value := (), log := ["doors closed"] }
```

## 4. Run the pre-flight check

Define `flightCheck`, a function with three parameters:

1. the fuel in the tanks, in liters,
2. the number of passengers on board,
3. the number of seats.

It logs, in order:

1. `fuel: <fuel>`,
2. `passengers: <passengers>/<seats>`,
3. `ready` if there are at least `1000` liters of fuel and no more passengers than seats, or `not ready` otherwise.

It returns whether the plane is ready.

```lean
#eval flightCheck 1200 48 50
-- { value := true, log := ["fuel: 1200", "passengers: 48/50", "ready"] }
#eval flightCheck 800 48 50
-- { value := false, log := ["fuel: 800", "passengers: 48/50", "not ready"] }
```
