# About

A new type starts with nothing.
Its values cannot be shown by `#eval`, compared with `==`, sorted, or used as the keys of a map, until the type has an instance of the right class.

Writing those instances by hand is dull work: compare the first fields, then the second, then the third.
For the common classes of the library, Lean can write the instance for you.
You only have to ask, with `deriving`, which you have been doing since your first enumeration.
This concept looks at what that line does.

## Deriving instances

`deriving` goes at the end of a `structure` or `inductive` definition, followed by the classes that you want.

```lean
structure Point where
  x : Nat
  y : Nat
  deriving Repr, BEq, Hashable, Ord
```

Each class gives the type something new:

| class      | what it provides                                                 |
| ---------- | ---------------------------------------------------------------- |
| `Repr`     | a way to show values, used by `#eval` and by the tests           |
| `BEq`      | `==` and `!=`, comparing the values field by field               |
| `Hashable` | `hash`, needed to use the type as a key of a `HashMap`           |
| `Ord`      | `compare`, comparing the first field, then the second, and so on |

```lean
#eval ({ x := 1, y := 2 } : Point)                            -- { x := 1, y := 2 }
#eval ({ x := 1, y := 2 } : Point) == { x := 1, y := 2 }      -- true
#eval compare ({ x := 1, y := 2 } : Point) { x := 1, y := 3 } -- Ordering.lt
```

A derived instance is an ordinary instance.
The only difference is who wrote it.

A class can only be derived when every field already has an instance of it.
`Point` can derive `Ord` because `Nat` has one.

## The order of a derived `Ord`

A derived `Ord` compares the fields in the order in which they are written, and moves on to the next field only when the earlier ones are equal.
So the order of the fields decides how values are sorted: `Point` sorts by `x` first, and by `y` among points with the same `x`.

For an enumeration, a derived `Ord` puts the constructors in the order in which they are written.

```lean
inductive Size where
  | small
  | medium
  | large
  deriving Repr, Ord

#eval compare Size.small Size.large -- Ordering.lt
```

A derived `Ord` works with everything that takes a comparison, such as sorting a list with `compare a b != .gt`.

## Your own types as keys

With `BEq` and `Hashable`, your own types can be keys of a `HashMap`.
As before, the file needs `import Std.Data.HashMap` at the top.

```lean
import Std.Data.HashMap
open Std

def places : HashMap Point String :=
  HashMap.ofList [({ x := 0, y := 0 }, "home"), ({ x := 3, y := 4 }, "school")]

#eval places[({ x := 3, y := 4 } : Point)]? -- some "school"
```

## Writing instances by hand

Some instances cannot be derived.
`ToString` is one: Lean cannot guess how you want your values to look.
You write it as an instance, as for any class.

```lean
instance : ToString Point where
  toString p := s!"({p.x}, {p.y})"

#eval s!"The treasure is at {({ x := 3, y := 4 } : Point)}" -- "The treasure is at (3, 4)"
```

`Repr` and `ToString` both turn a value into text, for different readers.
`Repr` is for programmers: it shows the value as you could write it in code.
`ToString` is for the users of a program, and it is what `s!"…"` uses.

Sometimes a derived instance exists, but does not do what you want.
A derived `BEq` compares every field exactly, but you might want words to be equal whatever their case.
Then you write the instance yourself, instead of deriving it.

```lean
structure Word where
  text : String

instance : BEq Word where
  beq a b := a.text.toLower == b.text.toLower

#eval ({ text := "Lean" } : Word) == { text := "LEAN" } -- true
```

## More classes that can be derived

| class         | what it provides                                                 |
| ------------- | ---------------------------------------------------------------- |
| `DecidableEq` | `==` and `!=` as `BEq` does, and an equality that proofs can use |
| `Inhabited`   | a `default` value, built from the defaults of the fields         |
| `Nonempty`    | the fact that the type has a value, without saying which         |

```lean
structure Pixel where
  red : Nat
  green : Nat
  deriving Repr, DecidableEq, Inhabited

#eval (default : Pixel)                                              -- { red := 0, green := 0 }
#eval ({ red := 1, green := 2 } : Pixel) == { red := 1, green := 2 } -- true
```

`BEq` and `DecidableEq` both give `==`, so a type needs only one of them.
Some functions of the library ask for `DecidableEq`, and it is the one to derive when you mean to prove something about the type.

`Inhabited` is what functions such as `xs[i]!` need: when they panic, they return the default value of the type.

## `<` from `Ord`

`Ord` gives `compare`, but not `<`.
One more line makes `<` use `compare`:

```lean
instance : LT Point := ltOfOrd

#eval ({ x := 1, y := 2 } : Point) < { x := 1, y := 3 } -- true
```

`leOfOrd` does the same for `<=`, and `maxOfLe` and `minOfLe` give `max` and `min`.

## Deriving after the fact

`deriving instance` adds an instance to a type that is already defined, including a type that somebody else wrote.

```lean
structure Tag where
  name : String

deriving instance Repr, BEq for Tag

#eval ({ name := "a" } : Tag) == { name := "a" } -- true
```

## Hash sets

With `BEq` and `Hashable`, a type can also be the element of a `HashSet`, from `Std.Data.HashSet`.

## Keeping `BEq` and `Hashable` in step

Values that are equal must have the same hash, or a map will not find them.
Derived instances always agree.
If you write one of the two by hand, write the other by hand as well: the `Word` above would need a `Hashable` instance that hashes the lowercase text.
