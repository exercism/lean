# Introduction

A hash map finds a key fast, but it keeps its entries in no particular order.
A tree map keeps its keys sorted.
It is the map to use when the order of the keys matters: to list the entries in order, to find the smallest or the largest key, or to find the key that is nearest to a value.

## Creating tree maps

Tree maps are in the module `Std.Data.TreeMap`.

```lean
import Std.Data.TreeMap
open Std

def empty : TreeMap Nat String := {}

def floors : TreeMap Nat String :=
  TreeMap.ofList [(30, "attic"), (0, "cellar"), (10, "hall")]
```

`TreeMap Nat String` is the type of tree maps with `Nat` keys and `String` values.
The keys must have an order, the one that `compare` gives: numbers, characters and strings all have one.

## The operations of a map

A tree map has the operations that you know from `HashMap`.
Each of them returns a new map, and the keys of the new map are sorted too.

```lean
#eval floors[10]?                    -- some "hall"
#eval floors[20]?                    -- none
#eval floors.getD 20 "nothing"       -- "nothing"
#eval floors.contains 30             -- true
#eval floors.size                    -- 3
#eval (floors.insert 20 "loft").size -- 4
#eval (floors.erase 0).size          -- 2
```

`insert` replaces the value of a key that is already in the map.

## Entries in order

`toList`, `keys` and `values` go through the map from the smallest key to the largest.
So does a `for` loop, and so does `foldl`, whose function receives the value so far, a key and its value.

```lean
#eval floors.toList -- [(0, "cellar"), (10, "hall"), (30, "attic")]
#eval floors.keys   -- [0, 10, 30]
#eval floors.values -- ["cellar", "hall", "attic"]

#eval floors.foldl (fun text height name => text ++ s!"{name}@{height} ") ""
-- "cellar@0 hall@10 attic@30 "
```

The order in which the entries were inserted plays no part.

## The smallest and the largest key

`minKey?` and `maxKey?` return the smallest and the largest key, and `minEntry?` and `maxEntry?` return them with their values.
They return an `Option`, because an empty map has no keys.

```lean
#eval floors.minKey?   -- some 0
#eval floors.maxEntry? -- some (30, "attic")
#eval empty.minKey?    -- none
```

## The nearest key

A tree map can look for a key that is close to a value, even when the value itself is not a key.

| function       | returns the entry with                          |
| -------------- | ----------------------------------------------- |
| `getEntryLE?`  | the largest key that is at most the value       |
| `getEntryLT?`  | the largest key that is less than the value     |
| `getEntryGE?`  | the smallest key that is at least the value     |
| `getEntryGT?`  | the smallest key that is greater than the value |

```lean
#eval floors.getEntryLE? 25 -- some (10, "hall")
#eval floors.getEntryGE? 25 -- some (30, "attic")
#eval floors.getEntryLE? 10 -- some (10, "hall")
#eval floors.getEntryLT? 10 -- some (0, "cellar")
#eval floors.getEntryGT? 30 -- none
```

## Tree sets

A tree set is a set that keeps its elements sorted.
It has no repeats, like every set.
Tree sets are in the module `Std.Data.TreeSet`.

```lean
def birds : TreeSet String := TreeSet.ofList ["owl", "crow", "owl", "finch"]

#eval birds.toList          -- ["crow", "finch", "owl"]
#eval birds.contains "crow" -- true
#eval birds.min?            -- some "crow"
#eval (birds.insert "auk").toList -- ["auk", "crow", "finch", "owl"]
```

`import Std` brings in tree maps, tree sets, and the rest of `Std` at once.
