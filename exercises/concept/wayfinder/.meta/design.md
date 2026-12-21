# Design

## Goal

The goal of this exercise is to teach the `Alternative` class: trying one computation after another, and making a computation fail.

## Learning objectives

- Know how to try several computations in turn with `<|>`.
- Know what `failure` is, and why it changes nothing next to `<|>`.
- Know how to state a requirement in a `do` block with `guard`.
- Know how to write an `Alternative` instance with `failure` and `orElse`, and why the second argument of `orElse` is a function.
- Know how to write a function that works for every alternative.

## Out of scope

- `List.firstM`, which does the work of task 5.
- `OptionT`, and `<|>` in a stack of monads.
- `<*` and `*>`.
- Parsers, which are the best-known use of `Alternative`.

## Concepts

`alternatives`:

- `<|>` for `Option`, `Except` and `IO`
- `failure` and `guard`
- the `Alternative` class and `orElse`
- functions for any alternative, and `optional`

## Prerequisites

- `applicatives`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The introduction writes an instance for a search that counts the places it looked in, and leaves the type that gathers reasons to the exercise.
`Way` mirrors the `Checked` of `hoist-manifest`: there `<*>` gathers the faults of every part, and here `<|>` gathers the reasons of every try.
The `Monad` instance of `Way` and the three checks are given, so that the tasks are about choosing between tries.
Task 1 asks for `guard` and task 2 forbids `match` and `if`, which the tests cannot enforce: the technique is the concept.
The tests of task 3 also run a `do` block with `guard` in `Way`, which works once the instance has a `failure`.
The introduction does not show `List.firstM`, so that task 5 is not a single call.
This is a side chapter of the story: it starts at the foot of the hoist of `expedition-journal` and `hoist-manifest`, and no later chapter relies on it.
