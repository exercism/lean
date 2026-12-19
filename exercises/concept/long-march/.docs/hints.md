# Hints

## General

- [Tail Recursion][fpil] in *Functional Programming in Lean* explains what makes a call a tail call, and why it matters on a long list.
- [Recursive Definitions][recursion] in the Lean reference explains how Lean handles recursive functions.
- A helper defined with `where` can use the parameters of the function it belongs to, so not every value has to be passed along.

## 2. Find the best day

- The starting value of an accumulator is also the answer for an empty list.

## 3. Reach a chamber

- Stopping early needs no keyword: a branch that does not call the helper again ends the recursion.

## 4. Find the longest streak

- The longest streak may be the one that is still running when the list ends.

[fpil]: https://lean-lang.org/functional_programming_in_lean/Programming___-Proving___-and-Performance/Tail-Recursion/
[recursion]: https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/
