# About

In most languages, nothing stops you from writing a function that never returns.
The program hangs, and you find out when you run it.

Lean is stricter.
Every Lean function must return a result, so for a recursive function, Lean has to be sure that it does not call itself forever.
This property is called **termination**, and Lean checks it when your code is compiled.

Why so strict?
Lean is also a language for proofs, and proofs and types may mention any function.
That is only safe if every call gives a result: from a function that never returns, anything at all could be "proved".

For you, the rule mostly means one thing: sometimes Lean rejects a recursive function that is correct, and you have to show it why the function ends.
This concept is about reading that situation and getting out of it.

## The idea: something gets smaller

A recursive function ends when each call is on a "smaller" problem, and problems cannot get smaller forever.
Lean looks for a **measure**: a natural number, computed from the arguments, that is smaller in every recursive call.
A natural number cannot go down forever, so the calls must stop.

In structural recursion, the measure is plain to see: `rest` is shorter than `x :: rest`, and `k` is smaller than `k + 1`.
Lean accepts those functions right away.

## When Lean sees it on its own

Lean can also find the measure in many functions that are not structural.
Here the argument of the recursive call is `n / 10`, which is not a piece of `n`.

```lean
def countDigits (n : Nat) : Nat :=
  if n < 10 then 1 else 1 + countDigits (n / 10)

#eval countDigits 2026 -- 4
```

Lean tries `n` as the measure, and has to prove that `n / 10` is smaller than `n`.
That is false for `0`, but the call is in the `else` branch, where `n < 10` is known to be false.
Lean uses the condition of the `if` as a fact, and the proof goes through.

~~~~exercism/caution
Lean can use the condition of an `if` as a fact when it is written with `<`, `>`, `<=`, `>=` or `=`, but not with `==` or `!=`.
In a recursive function, compare with `<` or `=`.
~~~~

## When Lean needs help

Sometimes Lean cannot find the measure, or cannot prove that it gets smaller.
Then it reports an error like this one:

```text
fail to show termination for
  remainders
...
Please use `termination_by` to specify a decreasing measure.
```

The error does not say that your function loops.
It says that Lean could not convince itself, and it asks for two things.

- `termination_by` tells Lean which value gets smaller with every call.
- `decreasing_by` gives Lean a proof that it really does.

```lean
def remainders (a b : Nat) : List Nat :=
  if b = 0 then []
  else (a % b) :: remainders b (a % b)
termination_by b
decreasing_by exact Nat.mod_lt _ (by omega)

#eval remainders 48 18 -- [12, 6, 0]
```

Follow the second argument through the calls: `18`, then `48 % 18 = 12`, then `18 % 12 = 6`, then `12 % 6 = 0`.
It gets smaller every time, so the measure is `b`.

In the recursive call, `b` is replaced by `a % b`, and Lean must be shown that `a % b < b`.
That is true because a remainder is always smaller than the number you divide by, as long as that number is not `0`.

The last line says exactly this, in the language of proofs:

- `Nat.mod_lt` is the name of that fact in the library,
- `exact` gives it to Lean as the proof,
- `_` lets Lean fill in an argument that it can work out by itself,
- `by omega` proves the condition, that `b` is not `0`, from the `if` above.

You do not need to understand proofs yet to use this line: a later concept covers them.
For now, treat it as a recipe for functions that recurse on a remainder.

The condition is written `b = 0`, not `b == 0`.
Both test whether `b` is `0`, but only `=` gives Lean a fact that it can use in the proof.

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
  This is true of `Nat`, `String`, `List` and most types that you will use.

Use `partial` only when there is no reasonable way to show that a function finishes.

## Which one to use

| situation                                                  | what to write                                   |
| ---------------------------------------------------------- | ----------------------------------------------- |
| the call is on a piece of the argument (`rest`, `k`)       | nothing                                         |
| the call is on a smaller number, after an `if` with `<`    | nothing: Lean usually finds the measure         |
| Lean reports "fail to show termination"                    | `termination_by`, and `decreasing_by` if needed |
| the function may not end, or nobody can prove that it does | `partial`                                       |

## A measure that is not an argument

The measure can be any expression that gives a natural number.
This function counts up, so no argument gets smaller, but the distance to the limit does.

```lean
def countUp (start limit : Nat) : List Nat :=
  if start < limit then start :: countUp (start + 1) limit else []
termination_by limit - start

#eval countUp 3 7 -- [3, 4, 5, 6]
```

Here `termination_by` is enough: once Lean knows the measure, it proves by itself that `limit - (start + 1)` is smaller than `limit - start` when `start < limit`.
`decreasing_by` is only needed when that automatic proof fails.

## Asking Lean which measure it found

`termination_by?` makes Lean print the measure that it found, in a form that you can paste into the code.

## Fuel

There is a way to make any recursion structural: give the function an extra `Nat`, the **fuel**, that goes down by one in every call, and stop when it runs out.
The function then always ends, at the price of an answer for the case where the fuel was too little.

```lean
def findPowerWithin (fuel n : Nat) : Option Nat :=
  match fuel with
  | 0 => none
  | fuel + 1 => if n % 7 == 1 then some n else findPowerWithin fuel (n * 3)

#eval findPowerWithin 10 2 -- some 162
#eval findPowerWithin 10 7 -- none
```

Unlike a `partial` function, this one can be reasoned about, and it cannot hang.

## `while` loops

If you have written `while` loops in Lean, this is also why they may run forever: Lean runs a `while` loop with a helper function from its library that is marked `partial`.
