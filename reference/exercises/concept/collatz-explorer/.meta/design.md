# Design

## Goal

The goal of this exercise is to teach how Lean checks termination, and what to do when it cannot.

## Learning objectives

- Know why Lean requires every function to terminate.
- Know that Lean can prove termination on its own in many cases, beyond structural recursion.
- Know how to read a termination error.
- Know how to give a measure with `termination_by` and a proof with `decreasing_by`.
- Know what `partial def` does, and what it costs.

## Out of scope

- What a proof is (see the `propositions` concept).
- `omega` (see the `tactics` concept).
- Well-founded relations, lexicographic measures, `WellFounded.fix`, `unsafe` and `implemented_by`.

## Concepts

`termination`:

- termination checking
- `termination_by`
- `decreasing_by`
- `partial`

## Prerequisites

- `recursion`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The proof needed for `greatestDivisor` is shown, almost unchanged, in the introduction, so that students only need to copy it.
