# Instructions

Your little brother gets a weekly allowance, and he keeps track of his money with your help.
His balance is an `Int` number of cents, because he sometimes borrows money from you and goes below zero.
Allowances and prices are `Nat` numbers of cents.

He also keeps his savings in a jar of coins:

```lean
structure Cents where
  value : Nat
  deriving Repr, BEq

structure Coins where
  fifties : Nat
  twenties : Nat
  tens : Nat
  ones : Nat
  deriving Repr, BEq
```

## 1. Update the balance

Define `balanceAfter`, a function with three parameters:

1. his balance,
2. the allowance he received,
3. the money he spent.

It returns his new balance, which may be negative.

```lean
#eval balanceAfter 100 500 250 -- 350
#eval balanceAfter 100 50 300  -- -150
```

## 2. Count the coins

The jar holds coins of `50`, `20`, `10` and `1` cents: `fifties` counts the coins of `50` cents, `twenties` the coins of `20` cents, `tens` the coins of `10` cents, and `ones` the coins of `1` cent.

Define an instance of `Coe Coins Cents`, which converts coins to the number of cents they are worth.

```lean
#eval (({ fifties := 2, twenties := 1, tens := 0, ones := 3 } : Coins) : Cents) -- { value := 123 }
#eval (({ fifties := 0, twenties := 0, tens := 0, ones := 0 } : Coins) : Cents) -- { value := 0 }
```

## 3. Check a purchase

Define `canAfford`, a function with two parameters:

1. the coins in the jar,
2. a price in cents.

It returns whether the coins are worth at least the price.

```lean
#eval canAfford { fifties := 2, twenties := 1, tens := 0, ones := 3 } { value := 120 } -- true
#eval canAfford { fifties := 2, twenties := 1, tens := 0, ones := 3 } { value := 150 } -- false
```

## 4. Work out the debt

Define `debt`, a function that takes his balance.
It returns, as a `Nat`, how many cents he owes you: nothing when the balance is zero or more.

```lean
#eval debt (-150) -- 150
#eval debt 350    -- 0
```
