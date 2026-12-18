# Hints

## General

- Each function needs one case for `.nobody` and one for `.person`.
- The [Inductive Types][inductive] chapter of the Lean reference covers recursive types.
- [Datatypes and Patterns][fpil] in *Functional Programming in Lean* shows recursive types and recursive functions on them.

## 1. Define the chart

- A constructor can take parameters, and a parameter can have the type being defined.
- Write the two teams as `(left right : Team)`.

## 2. Count the people

- A person counts as one, plus the people in both of their teams.

## 3. Count the levels

- `max a b` returns the larger of two numbers.

## 4. Add up the salaries

- This follows the same shape as `headcount`.

## 5. List the names

- `++` joins lists.

## 6. Give everyone a raise

- Build a new `.person` with the new salary and the raised teams.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/
