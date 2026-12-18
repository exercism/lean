# Design

## Goal

The goal of this exercise is to teach how to write simple tactic proofs, including a proof by induction.
The story is an inquest: what is known about one night is given as axioms, each task proves one step, and the student names the saboteur and proves the charge.

## Learning objectives

- Know how to start a tactic proof with `by`, and how to read the goal.
- Know how to use `intro` and `exact`, also with a fact applied to arguments.
- Know how to split goals with `constructor`.
- Know how to split on constructors with `cases`.
- Know how to use `unfold` or `simp` with `omega`.
- Know how to prove a fact about all numbers with `induction`.

## Out of scope

- `rw` chains, `calc`, `grind`, `mvcgen`, `conv` and writing `@[simp]` lemmas.
- Induction on lists: the introduction mentions it, and no task needs it.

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
What is given (`Crew`, the axioms and `burned`) is in `Extra.lean`, which `.meta/config.json` lists as an `editor` file: the student reads it in the online editor and cannot change it there, as in the practice exercise `reverse-list`.
`Extra.lean` opens the namespace `NightWatch` again, so every name is the same as if it were declared in the student's file.
The tests still check `burned` on three values, for a student who works locally and edits the file.
A student who wants to cheat still can, with an `axiom` of their own; Exercism does not try to stop that.

The predicates are axioms without a definition, so Lean cannot compute them: `rfl`, `decide` and `simp` fail, and the student has to combine the given facts.
Each task is built around one tactic of the concept: `intro` and `exact` (1), `constructor` (2), `cases` (3), `unfold` and `omega` (4), `induction` (5), and `exact` with earlier theorems (6).
The tests cannot check which tactics the student used, and a term proof passes too; the stub starts every proof with `by`.

In task 6 the student chooses the value of `saboteur`, and the theorem can only be proved for `Crew.brann`: `verdict` needs both the chance and the cutters, and the facts give neither to Tobin or Sefa.
The stub marks `saboteur` as `noncomputable`, and no test computes with it: a compiled constant whose value is `sorry` stops the test program when it starts, so the tests of tasks 1 to 5 could not run before task 6 is done.
The theorem alone pins the answer down.
The facts are consistent: they hold when `Lit` is true of every number, `Asleep` of Tobin and Sefa, and every other predicate of Brann only.

The story names the saboteur only through the proof, so the instructions of other exercises must not say who it was.
