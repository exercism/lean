# Design

## Goal

The goal of this exercise is to teach how to ask Lean about a program, and how to find a mistake in one.

## Learning objectives

- Know how to use `#eval`, `#check` and `#print` to explore a function.
- Know how to keep an example as a test with `#guard`.
- Know how to trace the calls of a function with `dbg_trace`.
- Know what a panic is, how to read its message, and that the program goes on with a default value.

## Out of scope

- `#reduce`, `#synth`, `#guard_msgs` and `#check_failure`.
- `example` and proofs as tests (see the `propositions` concept).
- `assert!`, `unreachable!` and `dbgTraceIfShared`.

## Concepts

`interacting-with-lean`:

- `#eval`, `#check`, `#print`, `#guard`
- `dbg_trace`
- panics and `panic!`

## Prerequisites

- `recursion`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

This is a debugging exercise: the stub is a complete program with four mistakes, so it has no `sorry`, and every task repairs one function.
Each mistake is meant for one tool: evaluating small values (task 1), a trace of a recursive helper (task 2), the message of a panic (task 3) and the declared order of parameters (task 4).
The tests cannot tell which tool a student used, so the instructions name none, and the hints point to them.
The value expected for a train without carts in task 3 is not `0`, so a solution that still panics there fails its test.
This is a side chapter of the story: it happens at the railway of `mine-carts`, and no later chapter relies on it.
