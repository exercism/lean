# Introduction

A generic function works for every type, and pays for that: it cannot do anything specific with its values.
It cannot add them, print them, or even compare them, because not every type can do those things.

But many useful functions lie in between.
A function that sorts a list does not work for every type, and it is not about one type either: it works for every type whose values can be compared.
A function that prints a report works for every type that can be turned into text.

A **type class** makes that "every type that can…" precise.
It names a set of operations, and each type that supports them says how, in its own way.

It is similar to an interface in Java or TypeScript, or a protocol in Swift.
The main difference is where the code lives.
A Java class lists the interfaces that it implements, inside the class.
In Lean, the implementation is a separate declaration, so you can add an operation to a type that somebody else wrote, including `Nat` and `String`.

## Declaring a class

A class lists the operations, called **methods**, with their types.

```lean
class Describe (α : Type) where
  describe : α → String
```

Read it as: a type `α` is describable if there is a function `describe` from `α` to `String`.
The class has no code yet.
It only says what an implementation has to provide.

## Instances

An **instance** provides the methods for one type.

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

Now there are two functions called `describe`, one for dogs and one for cats.
Methods are called like functions in the namespace of the class, and Lean picks the right instance from the type of the argument.

```lean
def rex : Dog := { name := "Rex" }
def tom : Cat := { name := "Tom", lives := 9 }

#eval Describe.describe rex -- "Rex the dog"
#eval Describe.describe tom -- "Tom the cat, with 9 lives"
```

The choice is made when the code is compiled, from the types alone.
Calling `Describe.describe 5` is an error, because nobody has written an instance for `Nat`.

## Functions with constraints

Here is the payoff.
A generic function can require that its type has an instance, by naming the class between square brackets.
In return, it may use the methods of the class on its values.

```lean
def introduce [Describe α] (x : α) : String :=
  "Meet " ++ Describe.describe x

#eval introduce rex -- "Meet Rex the dog"
#eval introduce tom -- "Meet Tom the cat, with 9 lives"
```

`[Describe α]` is called a **constraint**.
It means: this works for any type `α`, as long as it has a `Describe` instance.

`introduce` is written once.
It works for dogs and cats today, and for every type that gets an instance later, without a change.
Calling it with a type that has no instance is an error.

| a function of type…            | works for…                  | and may use…                   |
| ------------------------------ | --------------------------- | ------------------------------ |
| `Dog → String`                 | `Dog` only                  | everything about dogs          |
| `α → String`, `[Describe α]`   | every type with an instance | `describe`, and nothing else   |
| `α → String`                   | every type                  | nothing about the value        |

## Classes you already know

Many operations that you have used are methods of classes from Lean's standard library.

| operation    | class      |
| ------------ | ---------- |
| `toString x` | `ToString` |
| `a == b`     | `BEq`      |
| `a < b`      | `LT`       |
| `a + b`      | `Add`      |

That is why `toString` works for numbers, strings and lists alike: each type has its own instance.
It is also why `==` did not work for your own types until you wrote `deriving BEq`, which asks Lean to write the instance.

Your own types can have instances of these classes too.
String interpolation uses `toString`, so an instance of `ToString` makes a type usable inside `s!"…"`.

```lean
instance : ToString Dog where
  toString dog := dog.name

#eval s!"Who is a good dog? {rex}" -- "Who is a good dog? Rex"
```
