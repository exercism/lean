# Introduction

A function body is a single expression.
When that expression gets long, you can give names to its parts.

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

Each `let` goes on its own line, followed by the expression that gives the function its result.
Here, `paintCans` returns `cansNeeded + 1`.

You can add a type to a `let`, as with a `def`.

```lean
def secondsIn (hours : Nat) : Nat :=
  let minutes : Nat := hours * 60
  minutes * 60

#eval secondsIn 2 -- 7200
```

A local name can be reused: a new `let` with the same name hides the earlier one.
This is called shadowing.

```lean
def addTax (price : Nat) : Nat :=
  let price := price * 110
  price / 100

#eval addTax 50 -- 55
```

## `let` and `def`

A `def` at the top of a file defines a name that every later definition can use.
A `let` defines a name that only exists inside one expression.
Use `def` for things that are useful on their own, and `let` for intermediate steps.

## `where`

`where` defines helper functions after the body of a function.
A `where` helper belongs to its function: elsewhere it is not available under its short name.
Its full name is the function's name, a dot, and its own name, such as `boxesNeeded.roundUp`.

```lean
def boxesNeeded (books : Nat) : Nat :=
  roundUp books 12
where
  roundUp (n size : Nat) : Nat :=
    (n + size - 1) / size

#eval boxesNeeded 24 -- 2
#eval boxesNeeded 25 -- 3
```

`where` keeps the main idea of a function at the top, and the details below it.
