# Introduction

Lean never mixes types silently: a `Nat` is not an `Int`, and a function that wants an `Int` cannot take a `Nat` as it is.
But some conversions are always safe, and Lean inserts them for you.
These automatic conversions are called coercions.

## `Nat` to `Int`

Every natural number is also an integer, so Lean converts a `Nat` to an `Int` wherever an `Int` is needed.

```lean
def steps : Nat := 5
def change : Int := -3

def double (x : Int) : Int := x * 2

#eval double steps   -- 10
#eval steps + change -- 2
```

In `steps + change`, Lean sees one `Nat` and one `Int`, so it converts `steps` and does the addition on `Int`.

## The `↑` arrow

When Lean shows code with a coercion, it marks the conversion with an arrow, `↑`.
`#check` shows an expression and its type, without evaluating it.

```lean
#check steps + change -- ↑steps + change : Int
```

To ask for a coercion where Lean would not guess it, write the type you want after the value, in parentheses: `(steps : Int)`.
This is called a type ascription.
You do not need to write `↑` yourself: it is how Lean shows a coercion it inserted.

```lean
#eval (steps : Int) - 8 -- -3
#eval steps - 8         -- 0
```

The second line stays on `Nat`, where subtraction stops at `0`.

## When there is no coercion

Converting an `Int` to a `Nat` is not always possible: what should `-7` become?
So there is no coercion, and Lean reports an error.
You have to choose a conversion yourself:

```lean
#eval (-7 : Int).toNat  -- 0
#eval (-7 : Int).natAbs -- 7
#eval (12 : Int).toNat  -- 12
```

`toNat` turns negative numbers into `0`, and `natAbs` drops the sign.

## Coercions for your own types

A `Coe α β` instance tells Lean how to turn an `α` into a `β`.

```lean
structure Meters where
  value : Nat
  deriving Repr

structure Kilometers where
  value : Nat
  deriving Repr

instance : Coe Kilometers Meters where
  coe km := { value := km.value * 1000 }

def walk (distance : Meters) : String :=
  s!"walking {distance.value} m"

#eval walk ({ value := 3 } : Kilometers) -- "walking 3000 m"
```

Lean only uses a coercion when the types do not match.
If you want the converted value directly, write the target type as an ascription:

```lean
#eval (({ value := 2 } : Kilometers) : Meters) -- { value := 2000 }
```

Use coercions only for conversions that are always safe and unsurprising, like these.
