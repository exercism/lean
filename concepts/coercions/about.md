# About

Lean never mixes types silently: a `Nat` is not an `Int`, and a function that wants an `Int` cannot take a `Nat` as it is.
That strictness catches mistakes, and it would also be tiresome if every safe conversion had to be written out.

So Lean makes an exception for conversions that cannot go wrong.
It inserts them for you, wherever the types would otherwise not match.
These automatic conversions are called **coercions**.

Languages such as JavaScript convert freely, and are known for the surprises that follow.
Lean's coercions are a short, fixed list that you control: a conversion happens only if an instance says how, and you can add your own.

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

## Asking for a coercion

Lean inserts a coercion only where the types do not match.
Sometimes they do match, and you want the conversion anyway.

```lean
#eval steps - 8         -- 0
#eval (steps : Int) - 8 -- -3
```

In the first line, both sides are `Nat`s, nothing needs converting, and subtraction stops at `0`.
In the second, `(steps : Int)` says which type you want.
This is called a **type ascription**, and Lean inserts the coercion to make it true.

The type that is expected decides, and not the values.
When an `Int` is expected, Lean converts the numbers before it calculates.
When nothing is expected, as in a `let` without a type, the calculation stays on `Nat`.

```lean
def gap (a b : Nat) : Int :=
  a - b

def gapLate (a b : Nat) : Int :=
  let difference := a - b
  difference

#eval gap 3 8     -- -5
#eval gapLate 3 8 -- 0
```

In `gapLate`, the subtraction has already stopped at `0` when its result is converted.
Writing `let difference : Int := a - b` gives the same result as `gap`.

## When there is no coercion

Converting an `Int` to a `Nat` is not always possible: what should `-7` become?
So there is no coercion, and using an `Int` where a `Nat` is wanted is an error.
You have to choose a conversion yourself:

```lean
#eval (-7 : Int).toNat  -- 0
#eval (-7 : Int).natAbs -- 7
#eval (12 : Int).toNat  -- 12
```

`toNat` turns negative numbers into `0`, and `natAbs` drops the sign.

## Coercions for your own types

A coercion is one more type class.
An instance of `Coe α β` tells Lean how to turn an `α` into a `β`, in its method `coe`.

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

def trail : Kilometers := { value := 3 }

#eval walk trail -- "walking 3000 m"
```

`walk` wants `Meters` and gets `Kilometers`.
Lean finds the instance, and calls `coe` on the argument before the call.

To get the converted value itself, write the target type as an ascription.

```lean
#eval (trail : Meters)       -- { value := 3000 }
#eval (trail : Meters).value -- 3000
```

Use coercions only for conversions that are always safe and unsurprising, like these.
A conversion that can fail, or that loses information, should be a function with a name.

## The `↑` arrow

When Lean shows code with a coercion, it marks the conversion with an arrow, `↑`.
`#check` shows an expression and its type, without evaluating it.

```lean
#check steps + change -- ↑steps + change : Int
```

You can write `↑steps` yourself, in place of an ascription, when the type that is wanted is clear from the context.

## Coercions chain

Lean can combine coercions: from `Kilometers` to `Meters`, and from `Meters` to a third type, if both instances exist.

## Coercions that are already there

| from  | to         | why it is safe                          |
| ----- | ---------- | --------------------------------------- |
| `Nat` | `Int`      | every natural number is an integer      |
| `α`   | `Option α` | a value can always be wrapped in `some` |

The second one explains why a function that returns an option can end in a plain value.

```lean
def firstEven (a b : Nat) : Option Nat :=
  if a % 2 == 0 then a else if b % 2 == 0 then b else none

#eval firstEven 3 4 -- some 4
```

It is clearer to write the `some` yourself.

## Coercions to functions and to types

`CoeFun` lets a value be called like a function, and `CoeSort` lets a value be used where a type is expected.
Both are for library authors more than for everyday code.
