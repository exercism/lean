# About

As a program grows, names start to collide.
Two parts of it both want a function called `area`, or `isValid`, or `add`.
A **namespace** groups related names under a common prefix, so that each part can pick the names that suit it.

## Namespaces

```lean
namespace Temperature

def freezing : Int := 0

def isFreezing (celsius : Int) : Bool :=
  celsius <= freezing

end Temperature
```

Inside the namespace, its names can be used directly, as `isFreezing` uses `freezing`.
Outside, they have a full name that starts with the namespace.

```lean
#eval Temperature.isFreezing (-5) -- true
```

This is why every exercise file on this track is wrapped in a `namespace`: your definitions cannot clash with those of another exercise, or of Lean itself.

## `open`

Writing the prefix every time gets tedious.
`open` lets you use the names of a namespace without the prefix, until the end of the file or of the current namespace.

```lean
open Temperature

#eval isFreezing 3 -- false
```

`open … in` opens a namespace for the next command only.

```lean
open Temperature in
#eval freezing -- 0
```

## Types have namespaces too

Every type has a namespace with the same name.
The constructors of an inductive type live there, which is why they are called `Weather.sunny` or `Book.mk`.

You can add your own functions to the namespace of a type, either inside `namespace … end`, or by writing the full name in the `def`.

```lean
structure Counter where
  count : Nat
  deriving Repr, BEq

def Counter.increment (c : Counter) : Counter :=
  { c with count := c.count + 1 }
```

## Dot notation

Putting a function in the namespace of a type has a reward.
When `c` has the type `Counter`, `c.increment` means `Counter.increment c`.
This is called **dot notation**, and you have already used it for functions like `String.length`.

```lean
def start : Counter := ⟨0⟩

#eval start.increment       -- { count := 1 }
#eval start.increment.count -- 1
```

This is how Lean gets the look of methods without having objects.
`Counter.increment` is an ordinary function, the counter is an ordinary argument, and `start.increment` returns a new counter and leaves `start` as it was.

The rule has two steps.

1. Lean looks at the type of the value before the dot, here `Counter`, and looks up the function in the namespace of that name.
2. It passes the value as the first parameter of that type.

Any other arguments follow the function's name.

```lean
def Counter.add (c : Counter) (n : Nat) : Counter :=
  { c with count := c.count + n }

#eval (start.add 5).count -- 5
```

The parentheses matter: `start.add 5.count` would look for `count` on the number `5`.

## Dot notation in pipelines

A chain of such calls needs more and more parentheses.
`|>.` continues a pipeline with a dot call: `x |>.f y` means `x.f y`.

```lean
#eval start |>.add 5 |>.increment |>.count -- 6
```

## `private`

A `private def` can only be used in the file where it is defined.
Use it for helpers that are not meant for anyone else.

```lean
private def secretFactor : Nat := 42
```

## Nested namespaces

Namespaces can be nested, and a name with dots opens several at once.

```lean
namespace Shop.Prices

def apple : Nat := 3

end Shop.Prices

#eval Shop.Prices.apple -- 3
```

## Opening a part of a namespace

`open Name (a b)` brings in only the listed names, and `open Name hiding a` brings in all but the listed ones.

```lean
open Shop.Prices (apple) in
#eval apple * 2 -- 6
```

## Which argument does the dot fill?

The value before the dot becomes the first parameter whose type is the type of the namespace, and that need not be the first parameter of the function.

```lean
def Counter.addTo (n : Nat) (c : Counter) : Counter :=
  { c with count := c.count + n }

#eval (start.addTo 3).count -- 3
```

## The root namespace

A name that starts with `_root_.` is looked up from the top, ignoring the namespaces that are open.
It is rarely needed: it helps when a namespace defines a name that hides one from outside.
