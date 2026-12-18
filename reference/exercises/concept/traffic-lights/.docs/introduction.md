# Introduction

An enumeration is a type with a fixed list of values.
You define one with `inductive`, listing each value after a `|`.

```lean
inductive Weather where
  | sunny
  | cloudy
  | rainy
  deriving Repr, BEq
```

This defines a new type, `Weather`, with exactly three values.
Each value is called a constructor.

The last line, `deriving Repr, BEq`, lets the tests show the values, and lets you compare them with `==`.
You will learn what it does in detail later.
For now, add it to every type you define.

## Using the values

The full name of a constructor starts with the name of its type: `Weather.sunny`.

```lean
def today : Weather := Weather.sunny

#eval today                  -- Weather.sunny
#eval today == Weather.rainy -- false
```

When Lean already knows which type is expected, you can leave out the type's name and write just `.sunny`.

```lean
def tomorrow : Weather := .rainy
```

## Matching on an enumeration

`match` works on enumerations, with one pattern per constructor.

```lean
def needsUmbrella (weather : Weather) : Bool :=
  match weather with
  | .sunny => false
  | .cloudy => false
  | .rainy => true

#eval needsUmbrella tomorrow -- true
```

Lean knows every constructor of the type, so it checks that none is missing.
When every constructor has a pattern, no `_` is needed.
If you later add a new constructor, such as `snowy`, Lean points out every `match` that does not handle it yet.

A function can also be defined by patterns, and can match on several values at once.
`Weather → Bool → String` is the type of a function that takes a `Weather` and a `Bool`, and returns a `String`.

```lean
def outfit : Weather → Bool → String
  | .sunny, _ => "t-shirt"
  | .cloudy, true => "jacket"
  | .cloudy, false => "sweater"
  | .rainy, _ => "raincoat"

#eval outfit .cloudy true -- "jacket"
```
