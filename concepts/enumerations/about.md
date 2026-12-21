# About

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

## The dot in patterns

In a pattern, a bare name such as `sunny` is not a constructor: it is a new name that matches anything.
Always write the dot, `.sunny`, or the full name, `Weather.sunny`.
On this track, Lean reports the mistake, because the name is then unused.

## Opening the type's namespace

`open Weather` makes the short names available without the dot.

```lean
open Weather in
def isDry (weather : Weather) : Bool :=
  weather == sunny || weather == cloudy

#eval isDry .rainy -- false
```

## Enumerations are not numbers

The constructors of an enumeration have no number and no order unless you define one.
`Weather.sunny < Weather.rainy` is an error, and so is `Weather.sunny + 1`.
A function that needs a number for each value says which, with a `match`.

```lean
def warmth : Weather → Nat
  | .sunny => 3
  | .cloudy => 2
  | .rainy => 1

#eval warmth .sunny -- 3
```

## `Bool` is an enumeration

`Bool` is defined in the same way, with the two constructors `true` and `false`.
That is why `match` on a `Bool` needs exactly those two cases.
