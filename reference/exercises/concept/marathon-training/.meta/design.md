# Design

## Goal

The goal of this exercise is to teach imperative-style code with `do` blocks inside pure functions.

## Learning objectives

- Know how to write a pure function with `Id.run do`.
- Know how to declare and reassign mutable variables with `let mut` and `:=`.
- Know that `let mut` rebinds a local name, and that values stay immutable.
- Know how to loop over lists and ranges with `for`.
- Know how to use `while`, `break`, `continue` and early `return`.

## Out of scope

- `do` with `Option`, `Except` and `IO` (see the `do-notation` and `io` concepts).
- What `Id` is (see the `monads` concept).
- `repeat`, `ForIn` instances for custom types, and the rules for nested actions.

## Concepts

`loops`:

- `Id.run do`
- `let mut` and reassignment
- `for` loops over lists and ranges
- `while` loops
- `break`, `continue` and early `return`

## Prerequisites

- `lists`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`weeksToGoal` states that the weekly increase is at least `1`, so that a `while` loop always finishes.
