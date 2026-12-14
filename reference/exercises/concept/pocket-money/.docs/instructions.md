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
  quarters : Nat
  dimes : Nat
  nickels : Nat
  pennies : Nat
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

A quarter is worth `25` cents, a dime `10` cents, a nickel `5` cents and a penny `1` cent.

Define an instance of `Coe Coins Cents`, which converts coins to the number of cents they are worth.

```lean
#eval ((({ quarters := 2, dimes := 1, nickels := 0, pennies := 3 } : Coins) : Cents)) -- { value := 63 }
#eval ((({ quarters := 0, dimes := 0, nickels := 0, pennies := 0 } : Coins) : Cents)) -- { value := 0 }
```

## 3. Check a purchase

Define `canAfford`, a function with two parameters:

1. the coins in the jar,
2. a price in cents.

It returns whether the coins are worth at least the price.

```lean
#eval canAfford { quarters := 2, dimes := 1, nickels := 0, pennies := 3 } { value := 60 } -- true
#eval canAfford { quarters := 2, dimes := 1, nickels := 0, pennies := 3 } { value := 75 } -- false
```

## 4. Work out the debt

Define `debt`, a function that takes his balance.
It returns, as a `Nat`, how many cents he owes you: nothing when the balance is zero or more.

```lean
#eval debt (-150) -- 150
#eval debt 350    -- 0
```
