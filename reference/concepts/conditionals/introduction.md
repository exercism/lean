# Introduction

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

A comparison can be used wherever a `Bool` is expected.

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

In Lean, `if` is an expression: it has a value, like `3 + 4` has a value.
This is why `if` always needs an `else`.
Without one, there would be no value when the condition is false.

Both branches must have the same type.
In `ticketPrice`, both `5` and `10` are a `Nat`.

The condition can be any comparison or `Bool` value, including one built with `&&`, `||` and `!`.

```lean
def busFare (age : Nat) (hasPass : Bool) : Nat :=
  if age < 6 || hasPass then 0 else 2

#eval busFare 4 false  -- 0
#eval busFare 30 true  -- 0
#eval busFare 30 false -- 2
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
