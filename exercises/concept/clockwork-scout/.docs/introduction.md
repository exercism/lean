# Introduction

## Namespaces

A namespace groups related names under a common prefix.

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

Namespaces avoid clashes: two libraries can both have a function called `isFreezing`, in different namespaces.
This is also why every exercise file on this track is wrapped in a `namespace`.

## `open`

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
The constructors of an inductive type live there, which is why they are called `Light.red` or `Book.mk`.

You can add your own functions to a type's namespace, either inside `namespace … end`, or by writing the full name in the `def`.

```lean
structure Counter where
  count : Nat
  deriving Repr, BEq

def Counter.increment (c : Counter) : Counter :=
  { c with count := c.count + 1 }
```

## Dot notation

When `c` has the type `Counter`, `c.increment` means `Counter.increment c`.
This is called dot notation, and you have already used it for functions like `String.length`.

```lean
def start : Counter := ⟨0⟩

#eval start.increment       -- { count := 1 }
#eval start.increment.count -- 1
```

Lean passes `c` as the first parameter of type `Counter`.
Any other arguments follow the function's name.

```lean
def Counter.add (c : Counter) (n : Nat) : Counter :=
  { c with count := c.count + n }

#eval (start.add 5).count -- 5
```

## Dot notation in pipelines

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
