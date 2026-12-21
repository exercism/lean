# About

A function body is a single expression.
When that expression gets long, it gets hard to read, and the same piece of it may appear more than once.
The cure is to give names to its parts.

## `let`

`let` gives a name to a value inside a function.
The name can only be used after the `let`, and only inside that function.

```lean
def paintCans (width height : Nat) : Nat :=
  let area := width * height
  let cansNeeded := area / 10
  cansNeeded + 1

#eval paintCans 4 5 -- 3
```

Each `let` goes on its own line.
The last line has no `let`: it is the expression that gives the function its result.
Here, `paintCans` returns `cansNeeded + 1`.

A `let` looks like the assignment to a variable of other languages, but it is a definition.
The name stands for one value, and there is no way to change it afterwards: Lean has no `area = area + 1`.

You can add a type to a `let`, as with a `def`.

```lean
def secondsIn (hours : Nat) : Nat :=
  let minutes : Nat := hours * 60
  minutes * 60

#eval secondsIn 2 -- 7200
```

### Shadowing

A new `let` may use a name that already exists.
It does not change the old value: it defines a new name that hides the old one from there on.
This is called **shadowing**.

```lean
def addTax (price : Nat) : Nat :=
  let price := price * 110
  price / 100

#eval addTax 50 -- 55
```

On the right of the `:=`, `price` is still the parameter, `50`.
After that line, `price` is the new value, `5500`.

## `let` and `def`

A `def` at the top of a file defines a name that every later definition can use.
A `let` defines a name that only exists inside one function.
Use `def` for things that are useful on their own, and `let` for intermediate steps.

## `where`

`where` defines helper functions after the body of a function.
It keeps the main idea of a function at the top, and the details below it.

```lean
def boxesNeeded (books : Nat) : Nat :=
  roundUp books 12
where
  roundUp (n size : Nat) : Nat :=
    (n + size - 1) / size

#eval boxesNeeded 24 -- 2
#eval boxesNeeded 25 -- 3
```

A helper is written like a `def`, without the keyword.
It belongs to its function: elsewhere it is not available under its short name.
Its full name is the function's name, a dot, and its own name, such as `boxesNeeded.roundUp`.

```lean
#eval boxesNeeded.roundUp 25 12 -- 3
```

## A `let` is an expression

`let x := value` followed by an expression is itself an expression, so it can appear anywhere, and not only at the start of a function body.
On one line, a semicolon separates the definition from the expression that uses it.

```lean
def cube (n : Nat) : Nat :=
  let square := n * n; square * n

#eval cube 3 -- 27
```

## Local functions

A `let` can define a function, with parameters after the name.
Such a helper comes before its use, where a `where` helper comes after.

```lean
def perimeterAndBack (width height : Nat) : Nat :=
  let twice (n : Nat) : Nat := n * 2
  twice (twice width + twice height)

#eval perimeterAndBack 2 3 -- 20
```

## Several helpers

One `where` can hold several helpers, and a helper can use the parameters of its function.

```lean
def trip (km : Nat) : Nat :=
  fuel + toll
where
  fuel : Nat := km * 2
  toll : Nat := km / 10

#eval trip 100 -- 210
```
