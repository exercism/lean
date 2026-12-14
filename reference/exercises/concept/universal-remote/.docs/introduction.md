# Introduction

A generic function works for every type, so it cannot do anything specific with its values.
It cannot add them, print them, or even compare them.
A type class names a set of operations, and lets each type provide them in its own way.
It is similar to an interface in Java or TypeScript, or a protocol in Swift.

## Declaring a class

A class lists the operations, called methods, with their types.

```lean
class Describe (α : Type) where
  describe : α → String
```

This says: a type `α` can be described if there is a function `describe` from `α` to `String`.

## Instances

An instance provides the methods for one type.

```lean
structure Dog where
  name : String

structure Cat where
  name : String
  lives : Nat

instance : Describe Dog where
  describe dog := s!"{dog.name} the dog"

instance : Describe Cat where
  describe cat := s!"{cat.name} the cat, with {cat.lives} lives"
```

Methods are called like functions in the class's namespace.
Lean picks the right instance from the type of the argument.

```lean
#eval Describe.describe ({ name := "Rex" } : Dog)              -- "Rex the dog"
#eval Describe.describe ({ name := "Tom", lives := 9 } : Cat)  -- "Tom the cat, with 9 lives"
```

## Functions with constraints

A generic function can require that its type has an instance, by adding it between square brackets.

```lean
def introduce [Describe α] (x : α) : String :=
  "Meet " ++ Describe.describe x

#eval introduce ({ name := "Rex" } : Dog) -- "Meet Rex the dog"
```

`[Describe α]` means: this works for any type `α`, as long as it has a `Describe` instance.
Calling `introduce` with a type that has no instance is an error.

## Classes you already know

Many operations you have already used are methods of classes from Lean's standard library.

| Operation    | Class      |
| ------------ | ---------- |
| `toString x` | `ToString` |
| `a == b`     | `BEq`      |
| `a < b`      | `LT`       |
| `compare a b`| `Ord`      |

That is why `toString` works for numbers, strings and lists alike: each type has its own instance.
Your own types can have instances of these classes too.

```lean
instance : ToString Dog where
  toString dog := dog.name

#eval s!"Who is a good dog? {({ name := "Rex" } : Dog)}" -- "Who is a good dog? Rex"
```
