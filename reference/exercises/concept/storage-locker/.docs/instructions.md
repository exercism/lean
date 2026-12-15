# Instructions

You are writing the software for a self-storage building.
Its lockers can hold any kind of item: suitcases, bicycles, boxes of books, or anything else.
A locker has a number, and a list of the items inside:

```lean
structure Locker (α : Type) where
  number : Nat
  items : List α
  deriving Repr, BEq
```

`Locker String` is a locker for strings, and `Locker Nat` is a locker for numbers.

## 1. Store an item

Define `store`, a function with two parameters:

1. a locker,
2. an item.

It returns the locker with the item added after the items already inside.

```lean
#eval store { number := 7, items := ["tent"] } "bicycle" -- { number := 7, items := ["tent", "bicycle"] }
#eval store { number := 2, items := [] } 40              -- { number := 2, items := [40] }
```

## 2. Swap the contents of two lockers

Define `swapContents`, a function that takes two lockers holding the same kind of item.
It returns the two lockers with their items swapped.
Each locker keeps its own number.

```lean
#eval swapContents { number := 1, items := ["tent"] } { number := 2, items := ["kayak", "oar"] }
-- ({ number := 1, items := ["kayak", "oar"] }, { number := 2, items := ["tent"] })
```

## 3. Change what is inside

Define `mapLocker`, a function with two parameters:

1. a function that changes an item,
2. a locker.

It returns the locker with the function applied to every item.
The function may change the type of the items.

```lean
#eval mapLocker String.length { number := 3, items := ["tent", "kayak"] } -- { number := 3, items := [4, 5] }
#eval mapLocker (· * 2) { number := 4, items := [1, 2, 3] }               -- { number := 4, items := [2, 4, 6] }
```

## 4. Take an item out

Define `takeOut`, a function that takes a locker holding any type of item.
It returns the first item inside, together with the locker without that item.
If the locker is empty, it returns `none`.

The exercise file has no signature for `takeOut`: write it yourself, so that it works for every type of item.

```lean
#eval takeOut { number := 7, items := ["tent", "bicycle"] } -- some ("tent", { number := 7, items := ["bicycle"] })
#eval takeOut ({ number := 2, items := [] } : Locker Nat)   -- none
```
