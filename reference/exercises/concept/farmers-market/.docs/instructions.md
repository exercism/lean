# Instructions

Your family runs a stall at the farmers market.
At the end of each day, they write down every product they brought: its name, its price per unit in cents, how many units were sold, and how many are left.

```lean
structure Item where
  name : String
  price : Nat
  sold : Nat
  left : Nat
```

The examples below use these three items:

```lean
def honey : Item := { name := "honey", price := 800, sold := 3, left := 0 }
def kale : Item := { name := "kale", price := 200, sold := 0, left := 12 }
def apples : Item := { name := "apples", price := 50, sold := 30, left := 10 }
```

Help them make sense of the day.

## 1. Find what each product earned

Define `earnings`, a function that takes a list of items.
It returns how many cents each item earned, in the same order.

```lean
#eval earnings [apples]      -- [1500]
#eval earnings [honey, kale] -- [2400, 0]
```

## 2. Find what sold out

Define `soldOut`, a function that takes a list of items.
It returns the names of the items with no units left.

```lean
#eval soldOut [honey, kale] -- ["honey"]
#eval soldOut []            -- []
```

## 3. Count the day's revenue

Define `revenue`, a function that takes a list of items.
It returns the total number of cents earned by all items.

```lean
#eval revenue [honey, apples] -- 3900
#eval revenue []              -- 0
```

## 4. Find a product nobody bought

Define `firstUnsold`, a function that takes a list of items.
It returns the name of the first item that sold no units, or `none` if every item sold at least one.

```lean
#eval firstUnsold [honey, kale] -- some "kale"
#eval firstUnsold [honey]       -- none
```

## 5. Write the restock list

Before the next market day, the family restocks every product that sold at least one unit and has fewer than a given number of units left.

Define `restockList`, a function with two parameters:

1. a list of items,
2. the minimum number of units to keep.

It returns a line for each item to restock, in the same order, in the form `"<name>: <units to add>"`.
The units to add are what it takes to reach the minimum again.

```lean
#eval restockList [honey, kale] 5    -- ["honey: 5"]
#eval restockList [apples, honey] 20 -- ["apples: 10", "honey: 20"]
```
