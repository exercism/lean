# Introduction

Some things have only a few possible values: the days of the week, the suits of a deck of cards, the colors of a traffic light.
You could number them, or write them as strings, but then nothing stops a function from receiving day `9` or the color `"gren"`.

An **enumeration** is a type with a fixed list of values, which you name yourself.
You define one with `inductive`, listing each value after a `|`.

```lean
inductive Weather where
  | sunny
  | cloudy
  | rainy
  deriving Repr, BEq
```

This defines a new type, `Weather`, with exactly three values.
Each value is called a **constructor**.
A function that takes a `Weather` can only ever receive one of the three.

The last line, `deriving Repr, BEq`, lets `#eval` and the tests show the values, and lets you compare them with `==`.
A new type has neither ability until you ask for it.
You will learn what the line does in detail later; for now, add it to every type you define.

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

Here the type of `tomorrow` says that a `Weather` is expected, so `.rainy` can only mean `Weather.rainy`.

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

Leaving out the `_` is more than a way to save a line.
If you later add a new constructor, such as `snowy`, Lean points out every `match` that does not handle it yet.
A `_` would have swallowed the new value in silence.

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
