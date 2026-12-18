# Design

## Goal

The goal of this exercise is to introduce propositions, and simple proofs that Lean checks by computation.
The story frames a theorem as a check that Lean runs on every build: here on fixed values, and in `tactics` on every input.

## Learning objectives

- Know the difference between a `Bool` and a proposition (`Prop`).
- Know the connectives `=`, `∧`, `∨` and `∀`, and how to read `¬` and `→`.
- Know how to write a `theorem`.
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
- `theorem`
- `rfl` and `decide`

## Prerequisites

- `recursion`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests check each theorem with a function whose argument has the theorem's type, so a theorem with a changed statement does not compile.
They also check the given definitions on one value each, so that changing a definition does not make a theorem easy.
By default, a proof that still uses `sorry` fails the build, because the test runner treats warnings as errors.
A student who wants to cheat still can, with `set_option warn.sorry false` or an `axiom`; Exercism does not try to stop that.

`by decide` would prove every theorem here, so the instructions ask for `⟨_, _⟩` in task 3 and `Or.inl` or `Or.inr` in task 4.
The tests cannot check which form the student used.
