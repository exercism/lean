# Design

## Goal

The goal of this exercise is to teach how to chain computations that may fail with `do` blocks.

## Learning objectives

- Know how to write `do` blocks for `Option` and `Except`.
- Know how `let x ← e` and `(← e)` stop at the first failure.
- Know how to use `return`, `pure` and `throw`.
- Know how to recover from an error with `try … catch`.
- Know how to use `for` loops and `mapM` in these blocks.

## Out of scope

- What makes `do` work for many types (see the `monads` concept).
- `IO` (see the `io` concept).
- `guard`, `Alternative` and `MonadExcept`.

## Concepts

`do-notation`:

- `do` with `Option` and `Except`
- `←` and nested actions
- `return`, `pure` and `throw`
- `try … catch`
- `mapM`

## Prerequisites

- `except`
- `loops`
- `string-processing`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`Except` has no `BEq` instance in Lean 4.36, so the test file declares one before the tests.
