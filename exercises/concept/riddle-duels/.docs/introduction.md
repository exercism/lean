# Introduction

A hash map stores values under keys, like a dictionary in Python or an object in JavaScript.
Looking up a key is fast, however many entries the map has.

## Creating maps

Hash maps are in Lean's standard library, `Std`, so a file that uses them needs an `import` at the very top.
`open Std` lets you write `HashMap` instead of `Std.HashMap`.

```lean
import Std.Data.HashMap
open Std

def empty : HashMap String Nat := {}

def ages : HashMap String Nat :=
  HashMap.ofList [("Ana", 17), ("Ben", 19)]
```

`HashMap String Nat` is the type of maps with `String` keys and `Nat` values.
`{}` is the empty map, and `ofList` builds a map from a list of pairs.

## Looking up keys

`m[k]?` returns the value wrapped in `some`, or `none` when the key is not in the map.
`getD` returns a default value instead.

```lean
#eval ages["Ana"]?        -- some 17
#eval ages["Cleo"]?       -- none
#eval ages.getD "Cleo" 0  -- 0
#eval ages.contains "Ben" -- true
#eval ages.size           -- 2
```

## Changing maps

Like lists and arrays, maps are immutable: these functions return a new map.

```lean
#eval (ages.insert "Cleo" 18)["Cleo"]?    -- some 18
#eval (ages.erase "Ana").size             -- 1
#eval (ages.modify "Ana" (· + 1))["Ana"]? -- some 18
```

`insert` replaces the value if the key is already there.
`modify` changes the value of a key, and does nothing when the key is missing.

`alter` is the most flexible: its function receives the current value as an `Option`, and returns the new one as an `Option`.
Returning `none` removes the key.

```lean
def birthday (m : HashMap String Nat) (name : String) : HashMap String Nat :=
  m.alter name (fun age => match age with
    | some n => some (n + 1)
    | none => some 0)

#eval (birthday ages "Ana")["Ana"]?   -- some 18
#eval (birthday ages "Dara")["Dara"]? -- some 0
```

## Going over a map

`fold` combines all entries into a single value.
Its function receives the value so far, a key and its value.
`toList` and `keys` list the entries and keys.

```lean
#eval ages.fold (fun total _ age => total + age) 0 -- 36
```

The entries of a hash map are in no particular order.
Do not rely on the order of `toList`, `keys` or `fold`.

## Hash sets

A hash set is like a map with keys but no values.
It answers one question quickly: is this value in the set?

```lean
def seen : HashSet String := HashSet.ofList ["owl", "fox"]

#eval seen.contains "fox"      -- true
#eval (seen.insert "owl").size -- 2
```

Hash sets have their own module, `import Std.Data.HashSet`.
To use both hash maps and hash sets, you can also write `import Std`, which brings in all of `Std`.
