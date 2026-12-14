# Design

## Goal

The goal of this exercise is to teach how to write programs that print and read text.

## Learning objectives

- Know that `IO α` describes an action that produces an `α`.
- Know how to print with `IO.println` and `IO.print`.
- Know what `main` is.
- Know how to read a line from the standard input.
- Know how to use `do`, `←`, `return`, loops and `let mut` in `IO`.
- Know why logic should stay in pure functions.

## Out of scope

- Errors in `IO` (see the `io-errors` concept).
- Files, processes, time, randomness, `IO.Ref`, `ST`, tasks and concurrency.

## Concepts

`io`:

- `IO`
- `main`
- printing
- reading the standard input

## Prerequisites

- `do-notation`
- `string-processing`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests capture the standard output with `IO.FS.withIsolatedStreams`, and provide the standard input with `IO.withStdin` and a buffer stream.
Tasks 2 and 4 read the standard input, so the instructions show tables and a terminal session instead of `#eval` examples.
Lean 4.36 has no `IO.readLine`.
