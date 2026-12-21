# Hints

## General

- [Structure Inheritance][structures] and [Class Declarations][classes] in the Lean reference describe `extends` for structures and for classes.
- [Structures and Inheritance][fpil] in *Functional Programming in Lean* walks through an example.

## 1. Build the wardens

- Lean does not report a misspelled or misplaced type name in a signature as unknown: it quietly treats the name as a type parameter, and the errors then appear in other places.
  So the structures have to be called exactly `Sweeper` and `Sentry`, and stand above the functions and instances that use them.
- A structure that extends `Frame` does not list the fields of `Frame` again.

## 2. Reinforce a sentry

- An update with `with` can change an inherited field and a field of the structure itself at once.

## 3. Find the lighter frame

- `Frame.weight` can be called with dot notation on a sweeper or a sentry.
- A sweeper is not a `Frame`, so it cannot be the result as it is: the introduction shows where its frame is.

## 4. Put the sweepers to work

- `report` has a default implementation, so the instance does not have to define it.

## 5. Post the sentries

- An instance of a class that extends another class defines the methods of both, in one block.
- A method with a default can still be defined in an instance.

## 6. Call the roll

- A function that asks for a `Guard` instance may also use the methods of `Warden`.

[structures]: https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/#structure-inheritance
[classes]: https://lean-lang.org/doc/reference/latest/Type-Classes/Class-Declarations/
[fpil]: https://lean-lang.org/functional_programming_in_lean/Functors___-Applicative-Functors___-and-Monads/Structures-and-Inheritance/
