# Design

## Goal

The goal of this exercise is to teach the `Float` type in Lean.

## Learning objectives

- Know how to write `Float` literals, including with `e`.
- Know that `Float` division keeps the fractional part.
- Know how to turn a `Nat` or an `Int` into a `Float`.
- Know how to round with `floor`, `ceil` and `round`, and how to get a `Nat` back.
- Know that `Float` arithmetic is approximate.

## Out of scope

- `UInt64` as a type (see the `fixed-width-integers` concept).
- `Float32`, NaN and infinity.
- Formatting a `Float` with a chosen number of decimals.
- `OfScientific`.

## Concepts

`floats`:

- `Float` literals
- `Float` arithmetic
- conversions between `Nat`, `Int` and `Float`
- rounding
- precision

## Prerequisites

- `local-definitions`
- `chars`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

Test values are exactly representable as `Float`, because the tests compare results with `==`.
