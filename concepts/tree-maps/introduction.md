# Introduction

A hash map answers one question very fast: what is the value of this key?
It pays for that speed by keeping its entries in no particular order.
Ask it for its smallest key, or for its entries in order, and it has to look at everything.

Some questions are all about order.
Which train leaves next after 14:35?
What is the highest score so far?
Which floor is just below this height?

A **tree map** is a map that keeps its keys sorted at all times.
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
Here the keys are heights above the ground, and the values are the names of the floors of a house.

A hash map needs keys that can be hashed.
A tree map needs keys that can be put in order instead, with `compare`: numbers, characters and strings all can.

~~~~exercism/note
The name comes from the way the entries are stored: in a tree, with smaller keys to the left of each node and larger keys to the right.
To find a key, the map walks down from the top and goes left or right at every node, so it only looks at a few entries, even in a large map.
You never see the tree: you only see that the keys are always in order.
~~~~

## The operations of a map

A tree map has the operations that you know from `HashMap`, under the same names.

```lean
#eval floors[10]?              -- some "hall"
#eval floors[20]?              -- none
#eval floors.getD 20 "nothing" -- "nothing"
#eval floors.contains 30       -- true
#eval floors.size              -- 3
```

`insert` and `erase` return a new map, and the keys of the new map are sorted too.
You never sort a tree map yourself.

```lean
#eval (floors.insert 20 "loft").size -- 4
#eval (floors.erase 0).size          -- 2
```

`insert` replaces the value of a key that is already in the map.

## Entries in order

This is the first thing that a hash map cannot do.
`toList`, `keys` and `values` go through the map from the smallest key to the largest.

```lean
#eval floors.toList -- [(0, "cellar"), (10, "hall"), (30, "attic")]
#eval floors.keys   -- [0, 10, 30]
#eval floors.values -- ["cellar", "hall", "attic"]
```

The map was built from a list that started with the attic, and it still lists the cellar first.
The order in which the entries were inserted plays no part: only the keys count.

A `for` loop visits the entries in the same order, and so does `foldl`.
The function of `foldl` receives three things: the result so far, a key, and the value of that key.

```lean
#eval floors.foldl (fun text height name => text ++ s!"{name}@{height} ") ""
-- "cellar@0 hall@10 attic@30 "
```

## The smallest and the largest key

Because the keys are sorted, the two ends of the map are always at hand.
`minKey?` and `maxKey?` return the smallest and the largest key, and `minEntry?` and `maxEntry?` return them together with their values.

```lean
#eval floors.minKey?   -- some 0
#eval floors.maxEntry? -- some (30, "attic")
#eval empty.minKey?    -- none
```

They return an `Option`, because an empty map has no smallest key.

## The nearest key

The most useful question is often about a value that is not a key at all.
Someone stands at a height of `25`: which floor is below them, and which is above?
No floor has the key `25`, so `floors[25]?` is `none`.
A tree map can look for the nearest key instead.

| Function      | Returns the entry with                          |
| ------------- | ----------------------------------------------- |
| `getEntryLE?` | the largest key that is at most the value       |
| `getEntryLT?` | the largest key that is less than the value     |
| `getEntryGE?` | the smallest key that is at least the value     |
| `getEntryGT?` | the smallest key that is greater than the value |

The letters are short for "less or equal", "less than", "greater or equal" and "greater than".

```lean
#eval floors.getEntryLE? 25 -- some (10, "hall")
#eval floors.getEntryGE? 25 -- some (30, "attic")
```

The floor below `25` is the hall, and the floor above is the attic.

The difference between "at most" and "less than" only shows when the value is a key itself.

```lean
#eval floors.getEntryLE? 10 -- some (10, "hall")
#eval floors.getEntryLT? 10 -- some (0, "cellar")
#eval floors.getEntryGT? 30 -- none
```

Nothing is above the attic, so the last answer is `none`.

## Tree sets

A **tree set** is to a tree map what a hash set is to a hash map: only keys, and no values.
It keeps its elements sorted, and like every set, it holds each element once.
Tree sets are in the module `Std.Data.TreeSet`, which is imported at the top of the file, like every module.

```lean
import Std.Data.TreeSet

def birds : TreeSet String := TreeSet.ofList ["owl", "crow", "owl", "finch"]

#eval birds.toList                -- ["crow", "finch", "owl"]
#eval birds.contains "crow"       -- true
#eval birds.min?                  -- some "crow"
#eval (birds.insert "auk").toList -- ["auk", "crow", "finch", "owl"]
```

The second `"owl"` is gone, and the strings are in alphabetical order.

`import Std` brings in tree maps, tree sets, and the rest of `Std` at once.

## Hash map or tree map?

| You need                                         | Use       |
| ------------------------------------------------ | --------- |
| only to look up, insert and remove keys          | `HashMap` |
| the entries in the order of their keys           | `TreeMap` |
| the smallest key, the largest, or the nearest    | `TreeMap` |
| results that do not depend on an arbitrary order | `TreeMap` |

A hash map is a little faster at plain lookups.
A tree map is the better choice as soon as order comes into the question.
