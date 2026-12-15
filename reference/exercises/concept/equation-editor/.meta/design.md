# Design

## Goal

The goal of this exercise is to teach how to write simple tactic proofs, including proofs by induction.
The story frames each theorem as a fact that one of the editor's shortcuts relies on: a test checks a shortcut on a few inputs, while a theorem covers every input.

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
- `namespaces`
- `generics`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests check each theorem with a function whose argument has the theorem's type, so a theorem with a changed statement does not compile.
They also check the given definitions on a few values, so that changing a definition does not make a theorem easy.

Tactics can be combined in many ways, so the tests cannot force one: the instructions ask for `intro` and `constructor` in task 2 and `exact` in task 5, and `View` derives no `DecidableEq`, so `decide` cannot replace `cases` in task 3.
