# Hints

## General

- The [Coercions][coercions] chapter of the Lean reference explains when Lean inserts conversions.
- [Coercions][fpil] in *Functional Programming in Lean* explains coercions with examples.

## 1. Update the balance

- Make sure the subtraction happens on `Int`, not on `Nat`.

## 2. Count the coins

- An instance of `Coe` defines `coe`.

## 3. Check a purchase

- `(coins : Cents)` converts the coins with your instance.

## 4. Work out the debt

- There is no coercion from `Int` to `Nat`, so you need `toNat` or `natAbs`.

[coercions]: https://lean-lang.org/doc/reference/latest/Coercions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Coercions/
