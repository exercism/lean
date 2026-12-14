# Design

## Goal

The goal of this exercise is to teach how to write simple tactic proofs, including proofs by induction.

## Learning objectives

- Know how to start a tactic proof with `by`, and how to read the goal.
- Know how to use `simp`, `unfold` and `omega`.
- Know how to use `intro` and `exact`.
- Know how to split goals with `constructor`.
- Know how to split on constructors with `cases`.
- Know how to prove facts about all numbers and lists with `induction`.

## Out of scope

- `rw` chains, `calc`, `grind`, `mvcgen`, `conv` and writing `@[simp]` lemmas.

## Concepts

`tactics`:

- `by`
- `simp`, `unfold`, `omega`
- `intro`, `exact`
- `constructor`
- `cases`
- `induction`

## Prerequisites

- `propositions`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests check each theorem with a function whose argument has the theorem's type, so a theorem with a changed statement does not compile.
