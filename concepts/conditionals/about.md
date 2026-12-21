# About

A program has to make decisions: a child pays less than an adult, a heavy parcel costs more than a light one.
A decision starts with a question whose answer is a `Bool`, and most of those questions are comparisons.

## Comparing numbers

Lean compares numbers with the following operators.

| operator | meaning                  | example           |
| -------- | ------------------------ | ----------------- |
| `==`     | equal to                 | `3 == 3 -- true`  |
| `!=`     | not equal to             | `3 != 3 -- false` |
| `<`      | less than                | `3 < 5 -- true`   |
| `<=`     | less than or equal to    | `5 <= 5 -- true`  |
| `>`      | greater than             | `3 > 5 -- false`  |
| `>=`     | greater than or equal to | `3 >= 5 -- false` |

A comparison can be used wherever a `Bool` is expected, and combined with `&&`, `||` and `!`.

```lean
def isTeenager (age : Nat) : Bool :=
  age >= 13 && age <= 19

#eval isTeenager 15 -- true
#eval isTeenager 20 -- false
```

`<=` can also be written `≤`, and `>=` can also be written `≥`.

## `if` expressions

`if` chooses between two values, depending on a condition.

```lean
def ticketPrice (age : Nat) : Nat :=
  if age < 12 then 5 else 10

#eval ticketPrice 8  -- 5
#eval ticketPrice 30 -- 10
```

In many languages, `if` is a statement: it decides which commands run.
In Lean, `if` is an **expression**: it has a value, as `3 + 4` has a value.
If you know the conditional operator `condition ? a : b` of JavaScript or C, or `a if condition else b` of Python, this is the same idea.

Two rules follow from that.

- An `if` always needs an `else`.
  Without one, the expression would have no value when the condition is false.
- Both branches must have the same type.
  In `ticketPrice`, both `5` and `10` are `Nat`s.

Because an `if` is a value, it can stand anywhere a value can, for example in the middle of a calculation.
It then needs parentheses around it.

```lean
def busFare (age : Nat) (hasPass : Bool) : Nat :=
  2 + (if age < 6 || hasPass then 0 else 1)

#eval busFare 4 false  -- 2
#eval busFare 30 true  -- 2
#eval busFare 30 false -- 3
```

## More than two cases

For more than two cases, put another `if` in the `else` branch.
This is usually written as `else if`.

```lean
def shippingCost (kg : Nat) : Nat :=
  if kg < 2 then 5
  else if kg < 10 then 12
  else 30

#eval shippingCost 1  -- 5
#eval shippingCost 4  -- 12
#eval shippingCost 25 -- 30
```

The conditions are checked from top to bottom, and the first one that holds picks the value.
The second branch is only reached when `kg < 2` was false, so it does not need to check `kg >= 2` again.

## Returning a `Bool`

When the result of a function is itself a `Bool`, an `if` is rarely needed.
`if age >= 18 then true else false` says the same as `age >= 18`.

```lean
def isAdult (age : Nat) : Bool :=
  age >= 18

#eval isAdult 20 -- true
```

## Only the chosen branch is computed

Lean computes the condition first, and then only the branch that the condition picks.
The other branch is never run, so it may hold a calculation that would be slow or pointless in that case.

## Layout

An `if` can be written on one line or on several.
Lean does not care about the line breaks, as long as the continuation lines are indented.

```lean
def parcelClass (kg : Nat) : Nat :=
  if kg < 2 then
    1
  else
    2

#eval parcelClass 5 -- 2
```
