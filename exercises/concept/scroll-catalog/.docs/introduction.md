# Introduction

Lean's standard library has classes for showing, comparing and hashing values.
For most of them, Lean can write the instance for you: you only have to ask with `deriving`.

## Deriving instances

`deriving` goes at the end of a `structure` or `inductive` definition, followed by the classes you want.

```lean
structure Point where
  x : Nat
  y : Nat
  deriving Repr, BEq, Hashable, Ord, Inhabited
```

Each class gives the type something new:

| Class          | What it provides                                                     |
| -------------- | -------------------------------------------------------------------- |
| `Repr`         | a way to show values, used by `#eval`                                |
| `BEq`          | `==` and `!=`, comparing the values field by field                   |
| `DecidableEq`  | `==` and `!=` as `BEq` does, and an equality that proofs can use     |
| `Hashable`     | `hash`, needed to use the type as a key of a `HashMap`               |
| `Ord`          | `compare`, comparing the first field, then the second, and so on     |
| `Inhabited`    | a `default` value, built from the defaults of the fields             |

```lean
#eval ({ x := 1, y := 2 } : Point) == { x := 1, y := 2 }      -- true
#eval compare ({ x := 1, y := 2 } : Point) { x := 1, y := 3 } -- Ordering.lt
#eval (default : Point)                                       -- { x := 0, y := 0 }
```

`BEq` and `DecidableEq` both give `==`, so a type needs only one of them.
Some functions of the library ask for `DecidableEq`, and it is the one to derive when you mean to prove something about the type.

For an enumeration, a derived `Ord` puts the constructors in the order in which they are written.

```lean
inductive Size where
  | small
  | medium
  | large
  deriving Repr, Ord

#eval compare Size.small Size.large -- Ordering.lt
```

`Ord` gives `compare`, but not `<`.
One more line makes `<` use `compare`:

```lean
instance : LT Point := ltOfOrd

#eval ({ x := 1, y := 2 } : Point) < { x := 1, y := 3 } -- true
```

## Your own types as keys

With `BEq` and `Hashable`, your own types can be keys of a `HashMap`, or elements of a `HashSet`.
As before, the file needs `import Std.Data.HashMap` at the top.

```lean
import Std.Data.HashMap
open Std

def places : HashMap Point String :=
  HashMap.ofList [({ x := 0, y := 0 }, "home"), ({ x := 3, y := 4 }, "school")]

#eval places[({ x := 3, y := 4 } : Point)]? -- some "school"
```

## Writing instances by hand

`ToString` cannot be derived, because Lean cannot guess how you want your values to look.
You write it as an instance, as for any class.

```lean
instance : ToString Point where
  toString p := s!"({p.x}, {p.y})"

#eval s!"The treasure is at {({ x := 3, y := 4 } : Point)}" -- "The treasure is at (3, 4)"
```

Sometimes a derived instance exists but does not do what you want.
A derived `BEq` compares every field exactly, but you might want words to be equal whatever their case.
Then you write the instance yourself, instead of deriving it.

```lean
structure Word where
  text : String

instance : BEq Word where
  beq a b := a.text.toLower == b.text.toLower

#eval ({ text := "Lean" } : Word) == { text := "LEAN" } -- true
```
