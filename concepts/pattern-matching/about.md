# About

An `if` asks one yes-or-no question.
Many decisions are of another kind: a value can have one of several shapes, and each shape needs its own answer.
A chain of `else if … == …` handles that, but poorly: it is long, and nothing tells you when you forgot a case.

`match` is the tool for this.
It compares a value with a list of **patterns**, from top to bottom, and picks the result of the first pattern that fits.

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
Like `if`, a `match` is an expression: it has a value, and every result must have the same type.

It looks like the `switch` of other languages, with two differences.
There is no `break` and no falling through to the next case: exactly one result is picked.
And a pattern can do more than compare with a constant, as the next sections show.

## Patterns

There are three basic kinds of patterns.

| pattern  | example      | matches                         |
| -------- | ------------ | ------------------------------- |
| literal  | `3`, `'a'`   | only that value                 |
| wildcard | `_`          | any value                       |
| name     | `count`      | any value, and gives it a name  |

A literal can be a number, a character, a string, or `true` and `false`.

A name matches any value, as `_` does, and the result can then use the value under that name.

```lean
def describe (n : Nat) : String :=
  match n with
  | 0 => "none"
  | count => s!"{count} items"

#eval describe 0 -- "none"
#eval describe 5 -- "5 items"
```

On this track, a name that the result does not use is an error: write `_` instead.

Because the first pattern that fits wins, the order matters.
A wildcard or a name matches everything, so it goes last: no pattern after it could ever be reached.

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
Lean checks this when your code is compiled, before it ever runs.
If a case is missing, it reports an error.

```lean
-- error: missing cases, with the example `false`
def sign (b : Bool) : String :=
  match b with
  | true => "yes"
```

This check is one of the best reasons to use `match`: a forgotten case is found by the compiler, and not by a user.

For `Bool`, the error shows an example of a value that no pattern matches.
On numbers, characters and strings the error is less clear, so check that you have a `_` case.
Those types have too many values to list, which is why most matches on them end with `_`.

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

Read each line as a row of a table: the row fits when every one of its patterns fits.
With nested `if`s, the same function would hide that table.

## Matching on numbers with `n + 1`

A pattern such as `n + 1` matches any `Nat` of at least `1`, and gives the name `n` to the number that is one less.
So when the value is `3`, `n` is `2`.
In the same way, `n + 2` matches any number of at least `2`.
This works only for `Nat`, not for `Int`.

```lean
def stepsLabel (steps : Nat) : String :=
  match steps with
  | 0 => "start"
  | n + 1 => s!"step {n + 1}, after {n}"

#eval stepsLabel 0 -- "start"
#eval stepsLabel 3 -- "step 3, after 2"
```

The patterns `0` and `n + 1` together cover every `Nat`, so this match needs no `_`.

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

```lean
def fare (age : Nat) : Nat :=
  match age with
  | 0 => 0
  | n => if n < 12 then 2 else 4

#eval fare 0  -- 0
#eval fare 7  -- 2
#eval fare 30 -- 4
```

## `if` and `match`

An `if` is a `match` on a `Bool`: these two functions are the same.

```lean
def half (n : Nat) : Nat :=
  if n % 2 == 0 then n / 2 else n

def half' (n : Nat) : Nat :=
  match n % 2 == 0 with
  | true => n / 2
  | false => n
```

Use `if` for a yes-or-no question, and `match` when the shape of a value decides.

## Functions of several arguments by patterns

A function defined by patterns can match on all its arguments, separated by commas.

```lean
def both : Bool → Bool → Bool
  | true, true => true
  | _, _ => false

#eval both true true  -- true
#eval both true false -- false
```

## Naming a value and looking inside it

`name@pattern` gives a name to the whole value, while the pattern after the `@` is matched as usual.

```lean
def nextLabel : Nat → String
  | 0 => "first"
  | all@(n + 1) => s!"{all} comes after {n}"

#eval nextLabel 5 -- "5 comes after 4"
```

## Patterns that can never be reached

Lean reports an error for a pattern that comes after one that already covers it, such as a second `_`.
The message names the pattern as a redundant alternative.
