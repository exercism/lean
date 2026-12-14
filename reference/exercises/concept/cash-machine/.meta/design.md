# Design

## Goal

The goal of this exercise is to teach how to represent failures that carry an error with `Except`.

## Learning objectives

- Know how to build `Except ε α` values with `.ok` and `.error`.
- Know how to match on an `Except` value.
- Know how to describe errors with an enumeration.
- Know how to turn an `Except` into an `Option` with `toOption`.
- Know when to use `Option` and when to use `Except`.

## Out of scope

- Chaining computations that may fail with `do` (see the `do-notation` concept).
- Exceptions in `IO` (see the `io-errors` concept).
- `ExceptT` (see the `monad-transformers` concept) and `MonadExcept`.

## Concepts

`except`:

- `Except`
- error enumerations
- `toOption`

## Prerequisites

- `option`
- `generics`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`Except` has no `BEq` instance in Lean 4.36, so the test file declares one before the tests.
That instance compares errors with `==`, so task 1 asks for `deriving Repr, BEq`.
