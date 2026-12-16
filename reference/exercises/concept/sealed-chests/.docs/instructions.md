# Instructions

Behind the inner gate lies the archive of the Builders, and it is large enough for two crews to keep out of each other's way.
Along its first wall stand rows of numbered chests, sealed with wax, which hold whatever the Builders put into them: lenses, charts, coins.
A chest has a number, and a list of the items inside:

```lean
structure Chest (α : Type) where
  number : Nat
  items : List α
  deriving Repr, BEq
```

`Chest String` is a chest of strings, and `Chest Nat` is a chest of numbers.

## 1. Store an item

Define `store`, a function with two parameters:

1. a chest,
2. an item.

It returns the chest with the item added after the items already inside.

```lean
#eval store { number := 7, items := ["lens"] } "compass" -- { number := 7, items := ["lens", "compass"] }
#eval store { number := 2, items := [] } 40              -- { number := 2, items := [40] }
```

## 2. Swap the contents of two chests

Define `swapContents`, a function that takes two chests holding the same kind of item.
It returns the two chests with their items swapped.
Each chest keeps its own number.

```lean
#eval swapContents { number := 1, items := ["lens"] } { number := 2, items := ["chart", "ink"] }
-- ({ number := 1, items := ["chart", "ink"] }, { number := 2, items := ["lens"] })
```

## 3. Change what is inside

Define `mapChest`, a function with two parameters:

1. a function that changes an item,
2. a chest.

It returns the chest with the function applied to every item.
The function may change the type of the items.

```lean
#eval mapChest String.length { number := 3, items := ["lens", "chart"] } -- { number := 3, items := [4, 5] }
#eval mapChest (· * 2) { number := 4, items := [1, 2, 3] }               -- { number := 4, items := [2, 4, 6] }
```

## 4. Take an item out

Define `takeOut`, a function that takes a chest holding any type of item.
It returns the first item inside, together with the chest without that item.
If the chest is empty, it returns `none`.

The exercise file has no signature for `takeOut`: write it yourself, so that it works for every type of item.

```lean
#eval takeOut { number := 7, items := ["lens", "compass"] } -- some ("lens", { number := 7, items := ["compass"] })
#eval takeOut ({ number := 2, items := [] } : Chest Nat)    -- none
```
