# Design

## Goal

The goal of this exercise is to teach how to work with bit vectors, whose width is a part of their type.

## Learning objectives

- Know what `BitVec w` is, how to write a literal, and how to convert from and to `Nat`.
- Know how to read a bit, and how to use the bitwise operators, shifts and rotations on a bit vector.
- Know how to change the width: `++`, `extractLsb'` and `setWidth`.
- Know how to write a function for every width.

## Out of scope

- Signed readings and operations (`toInt`, `signExtend`, `sshiftRight`, `slt`).
- Proofs about bit vectors, `bv_decide`, and `BitVec.cast`.

## Concepts

`bit-vectors`:

- `BitVec w`, literals `n#w`, `BitVec.ofNat`, `toNat`
- wrapping arithmetic
- `getLsbD`, index notation
- `&&&`, `|||`, `^^^`, `~~~`, `<<<`, `>>>`, `rotateLeft`, `rotateRight`
- `++`, `extractLsb'`, `setWidth`
- functions with an implicit width
- `toBitVec`, `ofBitVec`

## Prerequisites

- `bitwise-operations`: the operators and the idea of a mask.
- `dependent-types`: a type that depends on a number, `Fin`, and index notation that needs a bound.

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

This is a side chapter of the story: it happens at the ring of `seven-lanterns`, and no later chapter relies on it.
The pattern of the lanterns turns out to be clockwork, and carries no clue.
