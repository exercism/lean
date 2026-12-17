# Design

## Goal

The goal of this exercise is to teach how to define new syntax with macros.

## Learning objectives

- Know how to declare a macro with `macro`, and what quotations and antiquotations are.
- Know how to declare syntax with `syntax`, and its expansion with `macro_rules`.
- Know how to match any number of arguments with `term,*` and `$xs,*`.
- Know how to write recursive expansions.
- Know how a macro can read a number literal, and report an error with `Lean.Macro.throwError`.
- Know that macros are hygienic.

## Out of scope

- Elaborators (`elab`), `MetaM`, `TermElabM` and custom tactics, because they need `import Lean`, which the test runner does not allow.
- How hygiene works.

## Concepts

`macros`:

- `macro`
- `syntax` and `macro_rules`
- quotations and antiquotations
- repetitions

## Prerequisites

- `notation`
- `loops`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The stub holds a placeholder macro for each of the spells of tasks 2 to 4, because the test file cannot be parsed without their syntax.
A placeholder stands for a string, not for `sorry`, so that the tests of an unwritten spell fail without stopping the others.
`repeat!` with a number above `5` is a compile-time error, which would stop the whole test file.
So the test file declares `expansionError!`, a macro that expands a term completely and stands for the message of the error, or for `""`, and the error is a test of task 3 like any other.
`unless` is already a keyword of `do` blocks, so the last macro is called `unless!`.
