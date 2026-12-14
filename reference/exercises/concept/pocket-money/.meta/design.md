# Design

## Goal

The goal of this exercise is to teach when Lean converts values automatically, and how to add such conversions for your own types.

## Learning objectives

- Know that Lean coerces `Nat` to `Int` where an `Int` is needed.
- Know how to read the `↑` arrow.
- Know how to ask for a coercion with a type ascription.
- Know that there is no coercion from `Int` to `Nat`, and how to convert with `toNat` and `natAbs`.
- Know how to write a `Coe` instance.

## Out of scope

- `CoeFun`, `CoeSort`, `CoeDep`, coercion chains and how coercions are found.

## Concepts

`coercions`:

- automatic coercions
- `↑`
- `Coe`
- explicit conversions with `toNat` and `natAbs`

## Prerequisites

- `operator-overloading`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.
