# Design

## Goal

The goal of this exercise is to teach the `Option` type in Lean.

## Learning objectives

- Know that `Option α` holds either `some` value or `none`.
- Know how to match on an option.
- Know how to use `if let some x := … then … else …`.
- Know how to use `getD`.
- Know how to use `map` and `bind`.
- Know how to use `<|>` to pick the first option with a value.

## Out of scope

- `Option` as a generic type (see the `generics` concept).
- Chaining options with `do` (see the `do-notation` concept).
- Errors with a reason (see the `except` concept).
- Practice with `isSome` and `isNone`: the concept shows them, but no task needs them.
- `get!`, which crashes the program on `none`.

## Concepts

`option`:

- `some` and `none`
- matching on options
- `if let`
- `getD`
- `map`, `bind`, `<|>`

## Prerequisites

- `namespaces` (for the story: the scout that maps these rooms is built in `clockwork-scout`)

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.
