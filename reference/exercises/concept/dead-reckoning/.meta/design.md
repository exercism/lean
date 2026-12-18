# Design

## Goal

The goal of this exercise is to teach how to make Lean's operators and number literals work for your own types.

## Learning objectives

- Know that operators are methods of type classes.
- Know which class is behind `+`, `-`, `*`, `/`, `%` and unary `-`.
- Know how to write `Add`, `Sub`, `Neg` and `HMul` instances.
- Know why heterogeneous classes such as `HMul` exist.
- Know how to give a meaning to number literals with `OfNat`.

## Out of scope

- New operator symbols (see the `notation` concept).
- The details of `HAdd` versus `Add`, `OfScientific` and default instances.

## Concepts

`operator-overloading`:

- operator classes
- heterogeneous operators
- `OfNat`

## Prerequisites

- `type-classes`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The scalar in task 3 is a `Nat`, so that a literal such as `3 * v` works without a type ascription.
`Int.natAbs` is introduced in the hints, as the exercise needs a `Nat` distance.
