# Introduction

Every Lean function must return a result.
For a recursive function, this means that Lean has to be sure that the function does not call itself forever.
This is called termination.

Lean relies on this rule: proofs and types may mention any function, and that is only safe if every call gives a result.

## When Lean sees it on its own

When every recursive call is on a structurally smaller argument, such as `rest` instead of `x :: rest`, Lean accepts the function right away.

Lean can also see many other cases on its own.
For example, `n / 10` is smaller than `n` whenever `n` is not `0`, so this function is accepted too.
In the `else` branch, Lean uses the `if` condition as a fact: here, that `n < 10` is false.
This works when the condition is written with `<`, `>`, `<=`, `>=` or `=`, but not with `==` or `!=`, so compare with `<` or `=` in a recursive function.

```lean
def countDigits (n : Nat) : Nat :=
  if n < 10 then 1 else 1 + countDigits (n / 10)

#eval countDigits 2026 -- 4
```

Lean found a measure that gets smaller with every call (here, `n` itself), and proved that it does.

## When Lean needs help

Sometimes Lean cannot find the measure, or cannot prove that it gets smaller.
Then it reports an error like this one:

```text
fail to show termination for
  remainders
...
Please use `termination_by` to specify a decreasing measure.
```

`termination_by` tells Lean which value gets smaller with every call.
`decreasing_by` gives Lean a proof that it really does.

```lean
def remainders (a b : Nat) : List Nat :=
  if b = 0 then []
  else (a % b) :: remainders b (a % b)
termination_by b
decreasing_by exact Nat.mod_lt _ (by omega)

#eval remainders 48 18 -- [12, 6, 0]
```

The condition is written `b = 0`, not `b == 0`.
Both test whether `b` is `0`, but only `=` gives Lean a fact it can use in the proof below; the `propositions` concept explains the difference.

Here, the measure is `b`.
In the recursive call, `b` is replaced by `a % b`, which is smaller than `b` because `b` is not `0`.
`Nat.mod_lt` is the fact that a remainder is smaller than the number you divide by.
`exact` gives Lean that fact as the proof, `_` lets Lean fill in an argument it can work out by itself, and `by omega` proves that `b` is not `0`.
You will learn more about proofs later.

## `partial`

Some functions do not finish for every input, and for others nobody knows how to prove that they do.
Then you can mark the function `partial`, and Lean will not check its termination.

```lean
partial def findPower (n : Nat) : Nat :=
  if n % 7 == 1 then n else findPower (n * 3)

#eval findPower 1 -- 1
#eval findPower 2 -- 162
```

`findPower 7` never returns: every multiple of `7`, times `3`, is still a multiple of `7`.

`partial` has a price:

- If the function does loop forever, your program hangs.
- Lean cannot reason about the function, so you cannot prove anything about it.
- The return type must have at least one value, so that Lean has something to stand in for a result.
  This is true of `Nat`, `String`, `List` and most types you will use.

Use `partial` only when there is no reasonable way to show that a function finishes.

If you have written `while` loops, this is also why they may run forever: Lean runs a `while` loop with a helper function from its library that is marked `partial`.
