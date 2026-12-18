# Introduction

`match` compares a value with a list of patterns, and picks the result of the first pattern that fits.

```lean
def dayName (day : Nat) : String :=
  match day with
  | 1 => "Monday"
  | 2 => "Tuesday"
  | 3 => "Wednesday"
  | _ => "Another day"

#eval dayName 2 -- "Tuesday"
#eval dayName 9 -- "Another day"
```

Each line starts with `|`, then a pattern, then `=>`, then the result.
As with `if`, every result must have the same type.

## Patterns

A literal, such as `3`, `'a'`, `"yes"` or `true`, matches only that value.

The wildcard `_` matches any value.

A name matches any value, and gives it that name in the result.
On this track, a name that the result does not use is an error: write `_` instead.

```lean
def describe (n : Nat) : String :=
  match n with
  | 0 => "none"
  | count => s!"{count} items"

#eval describe 0 -- "none"
#eval describe 5 -- "5 items"
```

Several patterns can share a result, written one after the other with `|`.

```lean
def isVowel (c : Char) : Bool :=
  match c with
  | 'a' | 'e' | 'i' | 'o' | 'u' => true
  | _ => false

#eval isVowel 'e' -- true
#eval isVowel 'x' -- false
```

## Every case must be covered

A `match` must have a result for every possible value.
This is checked when your code is compiled.
If a case is missing, Lean reports an error.
For `Bool` and for types you define yourself, the error shows an example of a value that no pattern matches.
On numbers, characters and strings the error is less clear, so check that you have a `_` case.

```lean
-- error: missing cases, with the example `false`
def sign (b : Bool) : String :=
  match b with
  | true => "yes"
```

This is why most matches on numbers, characters and strings end with `_`.

## Matching on several values

`match` can look at several values at once.
Separate them with commas, both after `match` and in each pattern.

```lean
def canEnter (age : Nat) (withAdult : Bool) : Bool :=
  match age, withAdult with
  | 0, _ => false
  | _, true => true
  | age, false => age >= 12

#eval canEnter 8 true   -- true
#eval canEnter 8 false  -- false
#eval canEnter 15 false -- true
```

## Matching on numbers with `n + 1`

A pattern such as `n + 1` matches any `Nat` of at least `1`, and gives the name `n` to the number that is one less.
This works only for `Nat`, not for `Int`.
In the same way, `n + 2` matches any number of at least `2`.

```lean
def stepsLabel (steps : Nat) : String :=
  match steps with
  | 0 => "start"
  | n + 1 => s!"step {n + 1}, after {n}"

#eval stepsLabel 0 -- "start"
#eval stepsLabel 3 -- "step 3, after 2"
```

## Defining functions by patterns

When a function does nothing but match on its argument, you can leave out the parameter name and the `match`.
Write the type of the function after the colon, and the patterns right after it.
`Nat → String` is the type of a function that takes a `Nat` and returns a `String`.

```lean
def ordinal : Nat → String
  | 1 => "first"
  | 2 => "second"
  | 3 => "third"
  | n => s!"number {n}"

#eval ordinal 2 -- "second"
#eval ordinal 7 -- "number 7"
```

## No guards

In some languages, a pattern can have an extra condition, called a guard.
Lean has no guards.
When a case needs a condition, match on the value, then use `if` in the result.
