# Design

## Goal

The goal of this exercise is to teach how to keep entries sorted by their keys with `Std.TreeMap`.

## Learning objectives

- Know when a tree map is a better choice than a hash map.
- Know that `toList`, `keys`, `values`, `foldl` and loops go through a tree map in the order of its keys.
- Know how to find the nearest key with `getEntryLE?` and its relatives.
- Know how to use a `Std.TreeSet` to sort values and drop repeats.

## Out of scope

- A custom order for the keys (the `cmp` argument of the type).
- `Std.DTreeMap`, `Std.ExtTreeMap` and the `Raw` variants.
- Your own types as keys (they need `deriving Ord`, see the `deriving` concept).

## Concepts

`tree-maps`:

- `Std.TreeMap`
- sorted traversal
- `minKey?`, `maxKey?`, `getEntryLE?`, `getEntryGE?`
- `Std.TreeSet`

## Prerequisites

- `ordering`

## Representer

This track has no representer.

## Analyzer

This track has no analyzer.

## Notes

The tests compare tree maps through `toList`, whose order is fixed for a tree map.
This is a side chapter of the story: it follows the race of `race-to-the-gate`, and no later chapter relies on it.
