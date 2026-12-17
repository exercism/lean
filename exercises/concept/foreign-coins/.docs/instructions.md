# Instructions

In the last chest of the archive stands a jar of coins that no money changer in Saltmere has ever seen.
It is welcome, because the expedition lives on credit: it has an account with the mapmakers' guild, and the account is often below zero.
The balance of the account is an `Int` number of coppers, while earnings and prices are `Nat` numbers of coppers.
The jar gets types of its own:

```lean
structure Coppers where
  value : Nat
  deriving Repr, BEq

structure Coins where
  suns : Nat
  moons : Nat
  stars : Nat
  grains : Nat
  deriving Repr, BEq
```

## 1. Count the coins

Sefa reads the faces of the Builders' coins: a sun is worth `50` coppers, a moon `20`, a star `10` and a grain `1`.

Define an instance of `Coe Coins Coppers`, which converts coins to the number of coppers they are worth.

```lean
#eval (({ suns := 2, moons := 1, stars := 0, grains := 3 } : Coins) : Coppers) -- { value := 123 }
#eval (({ suns := 0, moons := 0, stars := 0, grains := 0 } : Coins) : Coppers) -- { value := 0 }
```

## 2. Update the balance

Define `balanceAfter`, a function with three parameters:

1. the balance of the account,
2. the coppers that the expedition earned,
3. the coppers that it spent.

It returns the new balance, which may be negative.

```lean
#eval balanceAfter 100 500 250 -- 350
#eval balanceAfter 100 50 300  -- -150
```

## 3. Check a purchase

The brass peddler at the gate turns out to take the coins of its makers.

Define `canAfford`, a function with two parameters:

1. the coins in the jar,
2. a price in coppers.

It returns whether the coins are worth at least the price.

```lean
#eval canAfford { suns := 2, moons := 1, stars := 0, grains := 3 } { value := 120 } -- true
#eval canAfford { suns := 2, moons := 1, stars := 0, grains := 3 } { value := 150 } -- false
```

## 4. Work out the debt

Define `debt`, a function that takes the balance of the account.
It returns, as a `Nat`, how many coppers the expedition owes the guild: nothing when the balance is zero or more.

```lean
#eval debt (-150) -- 150
#eval debt 350    -- 0
```
