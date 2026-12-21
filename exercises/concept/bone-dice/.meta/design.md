# Design

## Goal

The goal of this exercise is to teach how to get random numbers in Lean, from an `IO` action and from a generator in pure code.

## Learning objectives

- Know how to get a random number in a range with `IO.rand`.
- Know what a seed is, and how to set it with `IO.setRandSeed`.
- Know how to make a generator with `mkStdGen`, and how to use it with `randNat`.
- Know why a pure function has to pass on the new generator, and return the last one.
- Know how to pick a random element of a list.

## Out of scope

- `stdNext`, `stdSplit` and the `RandomGen` class.
- `IO.stdGenRef`, and threading a generator with `StateM` (see the `state` concept).
- `IO.getRandomBytes` and random numbers for cryptography.

## Concepts

`randomness`:

- `IO.rand` and `IO.setRandSeed`
- `StdGen`, `mkStdGen`, `randNat`, `randBool`
- passing a generator along

## Prerequisites

- `io`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

Random results are tested by replaying a generator, so each task says exactly which calls of `randNat` it makes, and in which order.
`StdGen` has no `BEq` instance: a test checks the generator that a function returns through the next roll made with it.
The tests of `drawLot` and `drawingOrder` also check, over many seeds, that every name and every order comes up.
The seed of `IO.rand` belongs to the whole program, and the tests of task 5 are the only ones that use it.
This is a side chapter of the story: it happens on the landing of `riddle-guardian`, and no later chapter relies on it.
