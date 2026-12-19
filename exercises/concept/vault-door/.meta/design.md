# Design

## Goal

The goal of this exercise is to teach how `IO` actions throw, catch and clean up after exceptions.

## Learning objectives

- Know how to throw an exception with `throw (IO.userError …)`.
- Know how to catch it with `try … catch`, and read its message.
- Know how to run clean-up code with `finally`.
- Know how to turn an `Except` into an `IO` action with `IO.ofExcept`.
- Know when to use `Except` and when to use exceptions.

## Out of scope

- Combining errors with state (see the `monad-transformers` concept).
- `EIO`, the constructors of `IO.Error` and `MonadExcept`.

## Concepts

`io-errors`:

- `throw`
- `try … catch`
- `finally`
- `IO.ofExcept`

## Prerequisites

- `io`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests run each action with a helper that captures its output and turns its exception into an `Except String α`.
Task 5 reads the standard input, so the instructions show a table instead of `#eval` examples.
