# Design

## Goal

The goal of this exercise is to introduce dependent types through `Fin` and `Vector`.

## Learning objectives

- Know that types can mention values.
- Know what `Fin n` is, how to get its value, and that its arithmetic wraps around.
- Know what `Vector α n` is, and how to index it with a `Fin n`.
- Know how to build a `Fin n` from a `Nat` and a proof, using `if h : …`.
- Know how a function can require a proof as an argument.

## Out of scope

- Values with attached facts (see the `subtypes` concept).
- Σ- and Π-types by name, indexed inductive families and `Array.set` with proofs.

## Concepts

`dependent-types`:

- `Fin`
- `Vector`
- indexing with proofs

## Prerequisites

- `arrays`
- `propositions`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`Vector.modify` does not exist in Lean 4.36, so the hints suggest `set`.
