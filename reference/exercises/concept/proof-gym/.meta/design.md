# Design

## Goal

The goal of this exercise is to introduce propositions, and simple proofs that Lean checks by computation.

## Learning objectives

- Know the difference between a `Bool` and a proposition (`Prop`).
- Know the connectives `=`, `∧`, `∨`, `¬`, `→` and `∀`.
- Know how to write `theorem` and `example`.
- Know how to prove propositions with `rfl` and `by decide`.
- Know how to prove `∧` with `⟨_, _⟩` and `∨` with `Or.inl` and `Or.inr`.
- Know how `decide` turns a decidable proposition into a `Bool`, and why `if x < 5` works.

## Out of scope

- Statements about all numbers, and tactic proofs (see the `tactics` concept).
- `Classical`, `propext`, universes and `Sort`.

## Concepts

`propositions`:

- `Prop`
- logical connectives
- `theorem` and `example`
- `rfl` and `decide`

## Prerequisites

- `recursion`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests check each theorem with a function whose argument has the theorem's type, so a theorem with a changed statement does not compile.
A proof that still uses `sorry` fails the build, because the test runner treats warnings as errors.
