# About

Lean has two everyday types for whole numbers.
`Nat` is for numbers that are never negative: `0`, `1`, `2` and so on.
`Int` is for numbers that can be negative.

Having two types may look like a nuisance, but it lets a type say something useful.
A count of apples, a length or an age is a `Nat`, and no function that receives it ever has to wonder what to do with `-3`.

## `Nat`

A plain number like `12` is a `Nat` by default.
A `Nat` has no upper limit: it never overflows, however large it gets.

`Nat` supports the usual arithmetic operators.

```lean
#eval 3 + 4 -- 7
#eval 3 * 4 -- 12
#eval 7 / 2 -- 3
#eval 7 % 2 -- 1
```

The result of an operation on two `Nat`s is always a `Nat`.
So `/` cannot give `3.5`: it rounds down, to `3`.
`%` gives the remainder of that division.

### Subtraction on `Nat`

The same rule has a consequence that surprises almost everyone.
`8 - 20` cannot be `-12`, because `-12` is not a `Nat`.
Lean gives `0` instead.

```lean
#eval 8 - 2  -- 6
#eval 8 - 20 -- 0
```

Subtraction on `Nat` stops at `0`.
This is called **truncated subtraction**.

~~~~exercism/caution
Lean does not report an error when a `Nat` subtraction goes below zero.
If a result can be negative, the numbers have to be `Int`s.
~~~~

## `Int`

Use `Int` when you need negative numbers.

```lean
def temperature : Int := -5

#eval temperature -- -5
```

Subtraction on `Int` does not stop at `0`.

```lean
#eval (3 : Int) - 5 -- -2
```

The note `(3 : Int)` tells Lean to read the literal `3` as an `Int`.
Without it, `3 - 5` would be a subtraction of two `Nat`s, with the result `0`.
In a function whose parameters are `Int`s, no note is needed, because the types of the parameters already say it.

```lean
def difference (a b : Int) : Int :=
  a - b

#eval difference 3 5 -- -2
```

A negative literal needs parentheses when it is a function argument.

```lean
#eval difference 3 (-5) -- 8
```

Without the parentheses, Lean reads `difference 3 -5` as a subtraction: `(difference 3) - 5`.

`Int.natAbs` gives the absolute value of an `Int`: its distance from `0`, as a `Nat`.

```lean
#eval Int.natAbs (-5) -- 5
#eval Int.natAbs 3    -- 3
```

## `Nat` and `Int` do not mix by themselves

A `Nat` can be used where an `Int` is expected, because every natural number is an integer.
Lean converts it without being asked.

```lean
def apples : Nat := 3

#eval difference apples 5 -- -2
```

The other direction loses information, so it has to be asked for.
`Int.toNat` turns a negative number into `0`, and `Int.natAbs` drops the sign.

```lean
#eval (-4 : Int).toNat  -- 0
#eval (4 : Int).toNat   -- 4
#eval (-4 : Int).natAbs -- 4
```

## Division and remainder on `Int`

Division of two positive `Int`s behaves exactly as on `Nat`.

When one of the numbers is negative, Lean follows the mathematical convention that the remainder is never negative.
The quotient is then chosen so that `divisor * quotient + remainder == dividend`.

```lean
-- negative dividend
#eval (-7 : Int) / 3 -- -3
#eval (-7 : Int) % 3 -- 2

-- negative divisor
#eval 7 / (-3 : Int) -- -2
#eval 7 % (-3 : Int) -- 1
```

In exact division, `-7 / 3` and `7 / -3` are both `-2.333…`.
As a rule of thumb for `Int`:

- when the divisor is positive, the result is rounded down (`-2.333…` becomes `-3`),
- when the divisor is negative, the result is rounded up (`-2.333…` becomes `-2`).

Many languages round toward zero instead, and give `-2` and a remainder of `-1` for `-7 / 3`.
`Int.tdiv` and `Int.tmod` do that in Lean.

```lean
#eval Int.tdiv (-7) 3 -- -2
#eval Int.tmod (-7) 3 -- -1
```

## Division by zero

Dividing by zero is not an error in Lean: the result is `0`.
The remainder of a division by zero is the number itself.

```lean
#eval 7 / 0 -- 0
#eval 7 % 0 -- 7
```

Lean prefers functions that give an answer for every input.
Code that needs to treat a zero divisor differently has to check for it.

## Powers

`^` raises a number to a power.

```lean
#eval 2 ^ 10  -- 1024
#eval 2 ^ 100 -- 1267650600228229401496703205376
```

## Comparing numbers

You can compare numbers with `<`, `<=`, `>`, `>=`, `==` and `!=`.

```lean
#eval 3 < 5  -- true
#eval 3 == 3 -- true
```

A comparison gives `true` or `false`.
