# Design

## Goal

The goal of this exercise is to teach how to store, look up and update values in a hash map.

## Learning objectives

- Know how to import and open `Std`.
- Know how to create maps with `{}` and `ofList`.
- Know how to look up keys with `m[k]?`, `getD` and `contains`.
- Know how to change maps with `insert`, `erase`, `modify` and `alter`.
- Know how to go over a map with `fold`, and that its order is unspecified.
- Know what a hash set is.

## Out of scope

- Using your own types as keys (see the `deriving` concept, which covers `Hashable`).
- `Std.TreeMap`, `Std.DHashMap` and how hashing works.

## Concepts

`hash-maps`:

- `Std.HashMap`
- `Std.HashSet`

## Prerequisites

- `arrays`
- `string-processing` (for the story: Varro's crew returns to the camp found in `captains-log`)

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

Lean 4.36 has no `HashMap.empty`: the empty map is written `{}`, `∅` or `ofList []`.
`HashMap` has an order-independent `BEq` instance, so tests compare whole maps.
