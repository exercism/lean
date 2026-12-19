# Introduction

In most languages, a type describes a kind of value, such as "a number" or "a list of strings".
In Lean, a type can also mention values: "a number below 7", or "a list of exactly 3 strings".
These are called dependent types, because the type depends on a value.
They let Lean check, before the program runs, facts that other languages only check at run time, if at all.

## `Fin n`

`Fin n` is the type of natural numbers below `n`.
A `Fin 7` is one of `0`, `1`, …, `6`.

```lean
def thursday : Fin 7 := 3

#eval thursday.val -- 3
```

`.val` gives the number as a `Nat`.
Arithmetic on `Fin n` wraps around at `n`, so the result is always a valid `Fin n`.

```lean
#eval (6 : Fin 7) + 1 -- 0
#eval (5 : Fin 7) + 4 -- 2
```

## `Vector α n`

`Vector α n` is an array whose length, `n`, is part of its type.
Vector literals start with `#v`.

```lean
def scores : Vector Nat 3 := #v[10, 20, 30]

#eval scores.size -- 3
```

A vector of length `n` can be indexed with a `Fin n`, without any check at run time: the type guarantees that the index is valid.

```lean
def scoreOf (i : Fin 3) : Nat := scores[i]

#eval scoreOf 2 -- 30
```

`set` returns a vector of the same length, with one element replaced.

```lean
#eval scores.set 0 15 -- #v[15, 20, 30]
```

A function that takes a `Vector Nat 3` cannot be called with a vector of another length: that is a type error.

## Indexing with a proof

Arrays and vectors can also be indexed with a plain `Nat`, if Lean can see a proof that it is in range.
`if h : i < xs.size then … else …` checks the condition, and names its proof `h` in the `then` branch.
Inside that branch, `xs[i]` needs no `?` or `!`.

```lean
def safeGet (xs : Array Nat) (i : Nat) : Nat :=
  if h : i < xs.size then xs[i] else 0

#eval safeGet #[4, 5, 6] 1 -- 5
#eval safeGet #[4, 5, 6] 9 -- 0
```

The same kind of proof builds a `Fin n` from a `Nat`: `⟨i, h⟩` is the `Fin n` for the number `i`, where `h` proves `i < n`.

```lean
def toMonth (i : Nat) : Option (Fin 12) :=
  if h : i < 12 then some ⟨i, h⟩ else none

#eval toMonth 4  -- some 4
#eval toMonth 15 -- none
```

## Functions that take a proof

A function can ask for a proof as an argument.
Its callers must show that the condition holds, for example with `by decide`.

```lean
def first (xs : Array Nat) (h : xs.size > 0) : Nat :=
  xs[0]

#eval first #[4, 5] (by decide) -- 4
```
