# Design

## Goal

The goal of this exercise is to teach how to work with files and directories.

## Learning objectives

- Know how to build and take apart a `System.FilePath`.
- Know how to read a file with `IO.FS.readFile` and `IO.FS.lines`, and how to write one with `IO.FS.writeFile`.
- Know how to add to a file through a handle that is opened with `IO.FS.withFile`.
- Know how to check whether a path exists, and how to handle the error for a missing file.
- Know how to list a directory with `readDir`, and how to remove a file.

## Out of scope

- Binary files (`IO.FS.readBinFile` and `IO.FS.writeBinFile`), metadata and permissions.
- `walkDir`, `rename`, `removeDirAll` and other directory operations.
- Streams, and handles kept open beyond `withFile`.
- The `IO.Error` constructors, such as `noFileOrDirectory`.

## Concepts

`files`:

- `System.FilePath` and `/`
- `IO.FS.readFile`, `IO.FS.lines`, `IO.FS.writeFile`
- `IO.FS.withFile` and the mode `.append`
- `pathExists`, `readDir`, `IO.FS.removeFile`

## Prerequisites

- `io-errors`
- `arrays`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

Every test runs in a directory of its own, which `IO.FS.withTempDir` creates and removes.
The test runner's container is read-only except for `/tmp`, which is where temporary directories are made.
`readDir` returns its entries in no fixed order, so the tests sort the result of `visitors`.
`arrays` is a prerequisite because `IO.FS.lines` and `readDir` return arrays.
This is a side chapter of the story: it happens at the door of `vault-door`.
It repeats a clue that the main line gives elsewhere (Ilva came this way), and no later chapter relies on it.
