# Design

## Goal

The goal of this exercise is to teach how to combine effects by stacking monad transformers.

## Learning objectives

- Know what `ExceptT` adds to a monad.
- Know that `StateM σ` is `StateT σ Id`.
- Know how to name a stack with `abbrev`.
- Know that `get`, `set` and `throw` are lifted automatically.
- Know how to run a stack, layer by layer.
- Know that `ExceptT ε (StateM σ)` keeps the state changes made before an error.

## Out of scope

- `MonadLift` instances by hand, `liftM` and the transformer laws.
- Practice with `StateT σ IO`, lifting `IO` actions and `ReaderT`: the concept shows them, but no task needs them.

## Concepts

`monad-transformers`:

- `ExceptT`
- `StateM` as `StateT σ Id`
- lifting

## Prerequisites

- `state`
- `io-errors`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`Except` has no `BEq` instance in Lean 4.36, so the test file declares one before the tests.
