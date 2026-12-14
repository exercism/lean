# Design

## Goal

The goal of this exercise is to teach how to take strings apart, clean them up and build new ones.

## Learning objectives

- Know how to convert between strings and lists of characters.
- Know how to use `map`, `any`, `all` and `foldl` on strings, and loop over their characters.
- Know how to use `splitOn`, `intercalate`, `String.join` and `replace`.
- Know what a `String.Slice` is, and how to `.copy` it into a `String`.
- Know how to use `trimAscii`, `drop` and `take`.
- Know how to read numbers with `toNat?` and `toInt?`.

## Out of scope

- Reading lines from input (see the `io` concept).
- `String.Pos`, iterators, `String.split` with predicates, regular expressions and Unicode normalisation.

## Concepts

`string-processing`:

- strings as lists of characters
- splitting and joining strings
- slices and trimming
- reading numbers from strings

## Prerequisites

- `strings`
- `list-functions`
- `loops`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

`String.split` returns an iterator of slices in Lean 4.36, so the exercise uses `splitOn`, which returns a `List String`.
