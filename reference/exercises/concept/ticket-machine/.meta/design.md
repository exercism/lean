# Design

## Goal

The goal of this exercise is to teach how to thread state through a computation with `StateM`.

## Learning objectives

- Know what `StateM σ α` describes.
- Know how to use `get`, `set`, `modify` and `getModify`.
- Know how to run a computation with `run` and `run'`, and unwrap the result with `Id.run`.
- Know how loops and `mapM` thread the state.

## Out of scope

- State together with errors (see the `monad-transformers` concept).
- `ST`, `IO.Ref` and the `MonadState` classes.

## Concepts

`state`:

- `StateM`
- `get`, `set`, `modify`, `getModify`
- `run`, `run'`

## Prerequisites

- `monads`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`StateT.run` returns an `Id (α × σ)`, which has no `BEq` instance, so the tests unwrap results with `Id.run`.
