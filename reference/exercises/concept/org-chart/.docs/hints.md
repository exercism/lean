# Hints

## General

- Each function needs one case for `.nobody` and one for `.person`.
- The [Inductive Types][inductive] chapter of the Lean reference covers recursive types.

## 1. Count the people

- A person counts as one, plus the people in both of their teams.

## 2. Count the levels

- `max a b` returns the larger of two numbers.

## 3. Add up the salaries

- This follows the same shape as `headcount`.

## 4. List the names

- `++` joins lists.

## 5. Give everyone a raise

- Build a new `.person` with the new salary and the raised teams.

[inductive]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/
