# Hints

## General

- The [Propositions][props] chapter of the Lean reference explains `Prop` and the connectives.
- [Interlude: Propositions, Proofs, and Indexing][fpil] in *Functional Programming in Lean* introduces propositions and proofs.

## 1. A dozen cookies

- Lean can compute `boxesFor 12`.

## 2. Ten boxes go by van

- `isHeavy 10` is a `Bool` that Lean can compute, too.

## 3. A partial box counts

- Each side of the pair is a proof of one of the two facts.

## 4. Two boxes or three

- Work out `boxesFor 13` first, to know which side is true.

## 5. Standard orders go by bike

- The list is given, so Lean can check every element of it.

## 6. Check an order list

- `decide` turns a proposition into a `Bool`, as in the introduction.

[props]: https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Interlude___-Propositions___-Proofs___-and-Indexing/
