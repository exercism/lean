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

The tests cannot check that `repeat!` with a number above `5` fails, since that is a compile-time error.
The instructions still ask for it, and the exemplar shows it.
`unless` is already a keyword of `do` blocks, so the last macro is called `unless!`.
