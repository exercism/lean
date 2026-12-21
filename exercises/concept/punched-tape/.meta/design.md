# Design

## Goal

The goal of this exercise is to teach how to read and build binary data with `ByteArray`.

## Learning objectives

- Know what a `ByteArray` is, and how to create one, read it and build a new one from it.
- Know how to go through the bytes with a loop or a fold.
- Know how to turn a `String` into its UTF-8 bytes and back, and that the way back can fail.
- Know how to store a number in more than one byte.

## Out of scope

- Reading and writing binary files (`IO.FS.readBinFile`, `IO.FS.writeBinFile`): `files` is not a prerequisite.
- `ByteArray.copySlice`, `ByteSlice`, and the functions that take an index of type `USize`.
- Little-endian numbers, and numbers of more than two bytes.

## Concepts

`byte-arrays`:

- `ByteArray`, `ByteArray.empty`, `ByteArray.mk`
- `size`, `[i]!`, `[i]?`, `extract`, `toList`, `data`
- `push`, `++`, `set!`
- `for` loops and `foldl` over bytes
- `String.toUTF8`, `String.fromUTF8?`
- numbers of two bytes

## Prerequisites

- `bitwise-operations`: a number of two bytes is put together and taken apart with shifts and masks.
- `arrays`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests of task 4 and 5 build their tapes by hand, and not with `punch`, except where the instructions do: a mistake in task 3 should not hide in a tape that the same mistake reads back.
`ByteArray` has no `Repr` instance, so the tests compare the `data` of a byte array.
This is a side chapter of the story: it follows `prism-lock` inside the reckoner, and no later chapter relies on it.
The texts on the tapes are notes on the upkeep of the machine, and carry no clue.
