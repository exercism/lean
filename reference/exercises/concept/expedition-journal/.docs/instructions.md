# Instructions

The door opens on a shaft, and in the shaft hangs a hoist of the Builders: a cage on a rope, and a long way down.
From here on, nothing should happen without a line in the expedition journal, and you are tired of writing each line by hand.
So every step of the expedition now produces a value, together with the lines that it adds to the journal:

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

## 3. Write a line

Define `logStep`, a function that takes a message.
It returns a logged value with nothing interesting as its value, `()`, and the message as its only log line.

```lean
#eval logStep "lamps lit"  -- { value := (), log := ["lamps lit"] }
#eval logStep "ropes tied" -- { value := (), log := ["ropes tied"] }
```

## 4. Check the hoist

The shaft is `1000` feet deep, and the cage bears only so much.

Define `descentCheck`, a function with three parameters:

1. the length of the rope, in feet,
2. the load in the cage, in stone,
3. the load that the cage can bear, in stone.

It logs, in order:

1. `rope: <rope>`,
2. `load: <load>/<limit>`,
3. `ready` if there are at least `1000` feet of rope and the load is not above the limit, or `not ready` otherwise.

It returns whether the hoist is ready.

```lean
#eval descentCheck 1200 48 50
-- { value := true, log := ["rope: 1200", "load: 48/50", "ready"] }
#eval descentCheck 800 48 50
-- { value := false, log := ["rope: 800", "load: 48/50", "not ready"] }
```
