# Instructions

The stair brings you down to a dry gallery, where the crew has now camped for a week.
Tobin keeps the stores, and writes down every supply the expedition carries: its name, its cost per unit in coppers, how many units were used, and how many are left.

```lean
structure Supply where
  name : String
  cost : Nat
  used : Nat
  left : Nat
```

The examples below use these three supplies:

```lean
def oil : Supply := { name := "oil", cost := 800, used := 3, left := 0 }
def chalk : Supply := { name := "chalk", cost := 200, used := 0, left := 12 }
def candles : Supply := { name := "candles", cost := 50, used := 30, left := 10 }
```

Tonight he hands the book to you.

## 1. Find what each supply has cost

Define `costs`, a function that takes a list of supplies.
It returns what the used units of each supply cost, in coppers, in the same order.

```lean
#eval costs [candles]    -- [1500]
#eval costs [oil, chalk] -- [2400, 0]
```

## 2. Find what ran out

Define `ranOut`, a function that takes a list of supplies.
It returns the names of the supplies with no units left.

```lean
#eval ranOut [oil, chalk] -- ["oil"]
#eval ranOut []           -- []
```

## 3. Count the cost of the week

Define `totalCost`, a function that takes a list of supplies.
It returns what the used units of all supplies cost together, in coppers.

```lean
#eval totalCost [oil, candles] -- 3900
#eval totalCost []             -- 0
```

## 4. Find the dead weight

A supply that nobody has touched all week is dead weight, and the first one in the book stays behind.

Define `firstUnused`, a function that takes a list of supplies.
It returns the name of the first supply of which no unit was used, or `none` if every supply was used at least once.

```lean
#eval firstUnused [oil, chalk] -- some "chalk"
#eval firstUnused [oil]        -- none
```

## 5. Write the restock list

Brann's scout carries a note up to the brass peddler.
The crew restocks every supply that was used at least once and has fewer than a given number of units left.

Define `restockList`, a function with two parameters:

1. a list of supplies,
2. the minimum number of units to keep.

It returns a line for each supply to restock, in the same order, in the form `"<name>: <units to add>"`.
The units to add are what it takes to reach the minimum again.

```lean
#eval restockList [oil, chalk] 5    -- ["oil: 5"]
#eval restockList [candles, oil] 20 -- ["candles: 10", "oil: 20"]
```
