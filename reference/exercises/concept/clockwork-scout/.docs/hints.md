# Hints

## General

- [Namespaces and Sections][namespaces] in the Lean reference covers namespaces and `open`.
- [Namespaces][fpil] in *Functional Programming in Lean* shows namespaces and `open` with examples.
- Dot notation looks a function up in the namespace of the type of the value before the dot.

## 1. Wind the spring

- A definition between `namespace Scout` and `end Scout` gets `Scout.` in front of its name.
- An update of a structure keeps every field you do not name.

## 3. Move

- `Nat` subtraction stops at `0`, so a slack spring would not show up as a negative number.
- `x` and `y` are `Int`s, and may go below zero.

## 4. Circle a pillar

- A chain of dot calls can run over several lines: the introduction shows the operator for that.

[namespaces]: https://lean-lang.org/doc/reference/latest/Namespaces-and-Sections/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Additional-Conveniences/#namespaces
