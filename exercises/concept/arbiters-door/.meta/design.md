# Design

## Goal

The goal of this exercise is to introduce propositions and their proofs: facts that Lean checks by computation, and conclusions drawn from facts that are taken as given.
The story frames each theorem as a claim made to the Arbiter, a machine that only accepts proofs, and ends with a small investigation in which the student reaches the conclusion.

## Learning objectives

- Know the difference between a `Bool` and a proposition (`Prop`).
- Know the connectives `=`, `∧`, `∨` and `∀`, and how to read `¬` and `→`.
- Know how to write a `theorem`.
- Know how to prove propositions with `rfl` and `by decide`.
- Know how to prove `∧` with `⟨_, _⟩` and `∨` with `Or.inl` and `Or.inr`.
- Know how `decide` turns a decidable proposition into a `Bool`, and why `if x < 5` works.
- Know that an `axiom` states a fact without a proof.
- Know how to use a proof of `p → q` or of `∀ x, …` by applying it like a function.

## Out of scope

- Statements about all numbers, and tactic proofs (see the `tactics` concept).
- Proofs of `¬` and `→`, and taking `∧` and `∨` apart.
- `Classical`, `propext`, universes and `Sort`.

## Concepts

`propositions`:

- `Prop`
- logical connectives
- `theorem`
- `rfl` and `decide`
- `axiom`, and applying an implication

## Prerequisites

- `recursion`
- `monads` (for the story: the Arbiter's door lies below the hoist of `expedition-journal`, and one of the facts comes from `captains-log`)

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests check each theorem with a function whose argument has the theorem's type, so a theorem with a changed statement does not compile.
What is given (`numeral`, `plate`, `Traveler` and the axioms) is in `Extra.lean`, which `.meta/config.json` lists as an `editor` file: the student reads it in the online editor and cannot change it there, as in the practice exercise `reverse-list`.
`Extra.lean` opens the namespace `ArbitersDoor` again, so every name is the same as if it were declared in the student's file.
The tests still check the given definitions on one value each, for a student who works locally and edits the file.
By default, a proof that still uses `sorry` fails the build, because the test runner treats warnings as errors.
A student who wants to cheat still can, with `set_option warn.sorry false` or an `axiom` of their own; Exercism does not try to stop that.

`by decide` would prove every theorem of tasks 1 to 4, so the story asks for one claim of each shape, and the hints point at the proof form without naming it.
The tests cannot check which form the student used, and they cannot check that `allNines` uses `decide`.

Tasks 6 and 7 are about `HasLens`, `ReadPlate` and `Entered`, which are axioms without a definition.
Lean cannot compute them, so `rfl` and `by decide` fail, and the student has to combine the given facts.
In task 7 the student chooses the value of `lensBearer`, and the theorem can only be proved for `Traveler.ilva`: the facts give Varro no lens, and say nothing about Brann.
The stub marks `lensBearer` as `noncomputable`, and no test computes with it: a compiled constant whose value is `sorry` stops the test program when it starts, so the tests of tasks 1 to 6 could not run before task 7 is done.
The theorem alone pins the answer down.
The four facts are consistent: they hold when `HasLens` is true of Ilva only, and `ReadPlate` and `Entered` are true of Ilva and Varro.
