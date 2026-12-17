# Design

## Goal

The goal of this exercise is to teach how to declare operators and notations.

## Learning objectives

- Know how to declare infix operators with `infixl` and `infixr`.
- Know what precedence numbers mean, and the precedences of `+` and `*`.
- Know how to declare `prefix` operators.
- Know how to declare a pattern with `notation`.

## Out of scope

- Syntax with rules (see the `macros` concept).
- `declare_syntax_cat`, unexpanders and `@[app_unexpander]`.

## Concepts

`notation`:

- `infixl`, `infixr`
- `prefix`
- `notation`
- precedence

## Prerequisites

- `operator-overloading`
- `subtypes` (for the story: Ilva is found beyond the bridge of `guardians-scale`)

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The notations are declared inside the namespace, but are not `scoped`, so the tests can use them after importing the solution.
All four are declared in task 1, because the test file cannot be parsed without them: the functions behind the three operators are in the stub, and tasks 2 to 4 implement them.
The symbols were chosen because Lean's core library does not use them: `⊕` is the `Sum` type and `⟦ ⟧` is `Quotient.mk`.
