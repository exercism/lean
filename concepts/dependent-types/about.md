# About

In most languages, a type describes a kind of value: "a number", or "a list of strings".
Whether an index is inside the bounds of an array is found out when the program runs, with an exception or a crash if it is not.

In Lean, a type can also mention values: "a number below 7", or "an array of exactly 3 strings".
These are called **dependent types**, because the type depends on a value.
With them, Lean rules out a bad index before the program runs, and the running program needs no check at all.

## `Fin n`

`Fin n` is the type of the natural numbers below `n`.
A `Fin 7` is one of `0`, `1`, …, `6`: seven values, which is where the name comes from, "finite".

```lean
def thursday : Fin 7 := 3

#eval thursday.val -- 3
```

`.val` gives the number as a plain `Nat`.

Arithmetic on `Fin n` wraps around at `n`, like the hours of a clock, so the result is always a valid `Fin n`.

```lean
#eval (6 : Fin 7) + 1 -- 0
#eval (5 : Fin 7) + 4 -- 2
```

~~~~exercism/caution
A literal that is too large wraps around as well, without any warning: `(9 : Fin 7)` is `2`.
~~~~

## `Vector α n`

`Vector α n` is an array whose length, `n`, is part of its type.
Vector literals start with `#v`.

```lean
def scores : Vector Nat 3 := #v[10, 20, 30]

#eval scores.size -- 3
```

A `Vector Nat 3` and a `Vector Nat 2` are different types.
Giving one where the other is expected is a type error, like giving a `String` where a `Nat` is expected.

```lean
def bad : Vector Nat 3 := #v[10, 20] -- error: Type mismatch
```

Now the two types meet: every `Fin 3` is a valid index for every `Vector Nat 3`.
So indexing a vector of length `n` with a `Fin n` needs no `?` and no `!`, and never fails.

```lean
def scoreOf (i : Fin 3) : Nat := scores[i]

#eval scoreOf 2 -- 30
```

`set` returns a vector of the same length, with one element replaced.

```lean
#eval scores.set 0 15 -- #v[15, 20, 30]
```

## From a `Nat` to a `Fin`

A number that comes from outside, such as the input of a user, is a plain `Nat`, and may be out of range.
To make a `Fin n` of it, you need the number and a proof that it is below `n`: `⟨i, h⟩` is the `Fin n` for the number `i`, where `h` proves `i < n`.

The proof comes from a check.
`if h : i < n then … else …` tests the condition like any `if`, and also names its proof `h` in the `then` branch.

```lean
def toMonth (i : Nat) : Option (Fin 12) :=
  if h : i < 12 then some ⟨i, h⟩ else none

#eval toMonth 4  -- some 4
#eval toMonth 15 -- none
```

The check happens once, here.
Every function that later receives the `Fin 12` knows that it is in range, and does not check again.

## Indexing with a proof

The same `if h :` lets you index an array or a vector with a plain `Nat`.
Inside the `then` branch, Lean finds `h` on its own and accepts `xs[i]`.

```lean
def safeGet (xs : Array Nat) (i : Nat) : Nat :=
  if h : i < xs.size then xs[i] else 0

#eval safeGet #[4, 5, 6] 1 -- 5
#eval safeGet #[4, 5, 6] 9 -- 0
```

## How Lean checks `xs[i]`

`xs[i]` is only accepted when Lean can prove that `i` is in range.
It searches on its own, with a few tactics and the facts in scope.

| the index is                               | where the proof comes from                  |
| ------------------------------------------ | ------------------------------------------- |
| a literal, on a collection of known length | computation                                 |
| a `Fin n`, on a collection of length `n`   | the `Fin` carries it                        |
| a `Nat` checked by `if h : i < xs.size`    | `h`                                         |
| anything else                              | nowhere: use `xs[i]?`, `xs[i]!` or `if h :` |

```lean
#eval scores[1]  -- 20
#eval scores[5]? -- none
```

`scores[5]` is rejected, with the message `failed to prove index is valid`.

## Functions that take a proof

A function can ask for a proof as an argument.
Then the check is the caller's job, and the function itself cannot be called in a wrong way.

```lean
def first (xs : Array Nat) (h : xs.size > 0) : Nat :=
  xs[0]

#eval first #[4, 5] (by decide) -- 4
```

`first #[] (by decide)` does not compile, because `by decide` finds that `#[].size > 0` is false.

## Types that compute

The length in a vector's type is an ordinary expression, and functions on vectors compute with it.

```lean
#check scores.push 40    -- scores.push 40 : Vector Nat (3 + 1)
#check scores ++ scores  -- scores ++ scores : Vector Nat (3 + 3)
#eval scores.map (· + 1) -- #v[11, 21, 31]
```

`push` returns a longer vector, and its type says so, while `map` keeps the length.

The type of a result can even depend on an argument of the function.
The following function returns a different type for every `n`.

```lean
def zerosV (n : Nat) : Vector Nat n := Vector.replicate n 0

#eval zerosV 2 -- #v[0, 0]
#check zerosV  -- zerosV (n : Nat) : Vector Nat n
```

This is what "dependent" means in full: in `(n : Nat) → Vector Nat n`, the type on the right mentions the value on the left.

A parameter can also demand a shape.
A `Vector Nat (n + 1)` has at least one element, whatever `n` is, so its first element always exists.

```lean
def head (v : Vector Nat (n + 1)) : Nat := v[0]

#eval head #v[7, 8] -- 7
```

## More on `Fin` and `Vector`

| expression                         | result              | meaning                                            |
| ---------------------------------- | ------------------- | -------------------------------------------------- |
| `Fin.last 6`                       | `6`                 | the largest `Fin 7`                                |
| `(2 : Fin 7) - 3`                  | `6`                 | subtraction wraps around too                       |
| `List.finRange 3`                  | `[0, 1, 2]`         | every `Fin 3`, in a list                           |
| `Vector.replicate 3 'x'`           | `#v['x', 'x', 'x']` | the same element `n` times                         |
| `Vector.ofFn (fun i => i.val * 2)` | `#v[0, 2, 4, 6]`    | element `i` computed from `i`, as a `Vector Nat 4` |
| `scores.toArray`                   | `#[10, 20, 30]`     | the array, without the length in its type          |
| `scores.toList`                    | `[10, 20, 30]`      | the elements in a list                             |

`Vector.ofFn` receives each index as a `Fin n`, and takes `n` from the expected type.

```lean
def evens : Vector Nat 4 := Vector.ofFn (fun i => i.val * 2)

#eval evens -- #v[0, 2, 4, 6]
```

## When to use them

A `Fin n` or a `Vector α n` pays off when a size is fixed by the problem: the seven days of a week, the squares of a board, the registers of a machine.
For collections that grow and shrink freely, `List` and `Array` with `xs[i]?` stay simpler.
