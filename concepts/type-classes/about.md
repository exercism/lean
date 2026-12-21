# About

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

## Instances and type names

Lean finds an instance by the name of the type.
It looks through a name that was made with `abbrev`, so the new name has every instance of the type behind it.
It does not look through a name that was made with `def`: to Lean, that name is a type of its own, which has no instances yet.

```lean
abbrev Score := Nat
def Points := Nat

def best : Score := 5
def spent : Points := (5 : Nat)

#eval toString best -- "5"
-- error: failed to synthesize instance of type class ToString Points
#eval toString spent
```

## Opening the class

`open Describe` lets you write `describe rex` in place of `Describe.describe rex`.
The methods of the library's classes, such as `toString`, are already available under their short names.

## Classes with several methods

A class can have several methods, and a method does not have to be a function: it can be a plain value.

```lean
class Shape (α : Type) where
  name : String
  corners : α → Nat

structure Square where
  side : Nat

instance : Shape Square where
  name := "square"
  corners _ := 4

#eval Shape.name Square                      -- "square"
#eval Shape.corners ({ side := 2 } : Square) -- 4
```

## Instances that need other instances

An instance can have constraints of its own.
This one describes a list of anything that can be described.

```lean
instance [Describe α] : Describe (List α) where
  describe xs := ", ".intercalate (xs.map Describe.describe)

#eval Describe.describe [rex, { name := "Fido" }] -- "Rex the dog, Fido the dog"
```

Lean builds the instance for `List Dog` from the instance for `Dog`, and would do the same for a list of lists.

## Named instances

An instance can have a name, written before the colon.
It is then an ordinary definition that can be mentioned by name.

```lean
instance catDescribe : Describe Cat where
  describe cat := cat.name

#eval Describe.describe tom -- "Tom"
```

When two instances fit, Lean takes the one that was declared last, as here.

## How it works

An instance is a value: a structure that holds the methods.
A constraint `[Describe α]` is an extra parameter, which Lean fills in by searching the instances that it knows.
That search is called instance synthesis, which is the word that the error message above uses.
