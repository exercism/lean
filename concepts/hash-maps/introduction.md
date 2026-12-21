# Introduction

A list of pairs can record the age of each person, but finding one person means walking through the list.
A **hash map** stores values under keys, and finds the value of a key directly, however many entries it has.

It is the dictionary of Python, the `Map` or the object of JavaScript, and the `HashMap` of Java.
The one difference to keep in mind is the usual one: a Lean map never changes, and every update returns a new map.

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

A key may not be in the map, so a lookup has to say what happens then.
`m[k]?` returns an option: the value wrapped in `some`, or `none` when the key is missing.
`getD` returns a default value instead.

```lean
#eval ages["Ana"]?        -- some 17
#eval ages["Cleo"]?       -- none
#eval ages.getD "Cleo" 0  -- 0
#eval ages.contains "Ben" -- true
#eval ages.size           -- 2
```

## Changing maps

These functions return a new map, and leave the old one as it was.

```lean
#eval (ages.insert "Cleo" 18)["Cleo"]?    -- some 18
#eval (ages.erase "Ana").size             -- 1
#eval (ages.modify "Ana" (· + 1))["Ana"]? -- some 18
#eval ages.size                           -- 2
```

| function     | when the key is in the map | when the key is missing |
| ------------ | -------------------------- | ----------------------- |
| `insert k v` | replaces the value         | adds the entry          |
| `erase k`    | removes the entry          | does nothing            |
| `modify k f` | applies `f` to the value   | does nothing            |

## `alter`

Counting is the classic use of a map: add one to the count of a key, or start at one when the key is new.
`modify` cannot do it, because it does nothing for a missing key.

`alter` handles both cases at once.
Its function receives the current value as an option, `none` for a missing key, and returns the new value as an option.

```lean
def birthday (m : HashMap String Nat) (name : String) : HashMap String Nat :=
  m.alter name (fun age => match age with
    | some n => some (n + 1)
    | none => some 0)

#eval (birthday ages "Ana")["Ana"]?   -- some 18
#eval (birthday ages "Dara")["Dara"]? -- some 0
```

If the function returns `none`, the key is removed.

## Going over a map

`fold` combines all entries into a single value.
Its function receives the value so far, a key and its value.

```lean
#eval ages.fold (fun total _ age => total + age) 0 -- 36
```

~~~~exercism/caution
The entries of a hash map are in no particular order.
Do not rely on the order in which `fold`, `toList` or `keys` go through them.
~~~~
