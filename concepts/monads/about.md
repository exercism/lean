# About

You have written `do` blocks for three different types by now.

```lean
def sumOption (a b : Option Nat) : Option Nat := do
  let x ← a
  let y ← b
  return x + y

def sumExcept (a b : Except String Nat) : Except String Nat := do
  let x ← a
  let y ← b
  return x + y

def sumIO (a b : IO Nat) : IO Nat := do
  let x ← a
  let y ← b
  return x + y
```

The three bodies are the same, letter for letter.
Each one says: run a step, give its result a name, run the next step, and return something at the end.

What differs is what happens between two steps:

| Type       | What `let x ← step` does before it goes on                  |
| ---------- | ----------------------------------------------------------- |
| `Option`   | stops with `none` if the step found nothing                 |
| `Except ε` | stops with the error if the step failed                     |
| `IO`       | performs the action, such as reading a line or printing one |

A **monad** is a type that knows how to chain steps in this way.
The word has a reputation for being difficult, mostly because its definition is short and abstract.
You have been using monads since your first `do` block: this concept only shows what is underneath.

## Chaining steps by hand

To see what a monad does, write `sumOption` without `do`.

```lean
def sumByHand (a b : Option Nat) : Option Nat :=
  match a with
  | none => none
  | some x =>
    match b with
    | none => none
    | some y => some (x + y)
```

Every step needs a `match`, and every `match` says the same thing: if there is nothing, stop, and otherwise go on with the value.
With five steps, the code would be five levels deep.

The repeated part can be a function of its own.
It takes a first step, and a function that says how to go on with the result of that step.
For `Option`, this function is called `Option.bind`.

```lean
#eval (some 4).bind (fun x => some (x + 1))            -- some 5
#eval (none : Option Nat).bind (fun x => some (x + 1)) -- none
```

In the first line, the step gave `4`, so `bind` passes `4` on to the function.
In the second line, the step gave nothing, so `bind` stops, and the function is never called.

## `pure` and `bind`

A monad is a type `m`, such as `Option`, with two operations.

- `bind : m α → (α → m β) → m β` runs a first step, and passes its result to a function that computes the next step.
  It is where each monad says what "and then" means.
- `pure : α → m α` turns a plain value into a step that does nothing special: `some x` for `Option`, `.ok x` for `Except`, and for `IO` an action that has no effect and returns `x`.

`>>=` is the operator for `bind`, with the first step on the left and the function on the right.

```lean
#eval some 3 >>= (fun x => if x > 2 then some (x * 10) else none) -- some 30
#eval some 1 >>= (fun x => if x > 2 then some (x * 10) else none) -- none
```

## What `do` stands for

A `do` block is a more readable way to write a chain of `>>=`.
Lean translates one into the other, line by line:

| In a `do` block           | Without `do`                 |
| ------------------------- | ---------------------------- |
| `let x ← step` and a rest | `step >>= fun x =>` the rest |
| `return value`            | `pure value`                 |

So these two functions are the same:

```lean
def addBoth (a b : Option Nat) : Option Nat :=
  a >>= (fun x => b >>= (fun y => pure (x + y)))

def addBoth' (a b : Option Nat) : Option Nat := do
  let x ← a
  let y ← b
  return x + y

#eval addBoth (some 1) (some 2)  -- some 3
#eval addBoth' (some 1) (some 2) -- some 3
#eval addBoth' (some 1) none     -- none
```

Nothing in the translation mentions `Option`.
That is the point: `do` works for every type that has `pure` and `bind`, and each type brings its own meaning for them.

## The `Monad` class

`Monad` is the type class that holds `pure` and `bind`.
`Option`, `Except ε` and `IO` all have an instance.
So does `Id`, the monad in which nothing happens between two steps, which you met as `Id.run do`.

Like a generic type, a monad is a container without its contents: the instance is for `Option`, and not for `Option Nat`.

## Writing your own monad

Any type with a `Monad` instance can be used with `do`, including your own.
Here is a type that carries a value, and counts the steps that it took to compute it:

```lean
structure Counted (α : Type) where
  value : α
  steps : Nat
  deriving Repr
```

The instance has to answer two questions.

1. What is a step that does nothing special?
   It is a value that took no steps at all.
2. What does "and then" mean?
   Run the first step, pass its value to the function to get the second step, and add up the two counts.

```lean
instance : Monad Counted where
  pure x := { value := x, steps := 0 }
  bind first next :=
    let second := next first.value
    { value := second.value, steps := first.steps + second.steps }
```

Now `do` works for `Counted`.
`tick` is a step that counts as one, and returns nothing of interest.

```lean
def tick : Counted Unit := { value := (), steps := 1 }

def addThree (n : Nat) : Counted Nat := do
  tick
  tick
  tick
  return n + 3

#eval addThree 10 -- { value := 13, steps := 3 }
```

Nobody added the counts in `addThree`: `bind` did, between every two lines.
That is what a monad is for: the bookkeeping is written once, in the instance, and every `do` block gets it for free.

The type of `tick` is `Counted Unit`.
`Unit` is a type with a single value, written `()`, which is used where there is nothing to return.
A step of that type can stand on a line by itself.
A step that returns a value needs a name, as in `let x ← step`, or `let _ ← step` to throw the value away.

## `Functor` and `<$>`

Often a step is fine as it is, and only its result needs one more change.
`f <$> x` applies the function `f` to the value inside `x`, and leaves everything else about `x` alone.

```lean
#eval (· + 1) <$> some 3      -- some 4
#eval (· + 1) <$> addThree 10 -- { value := 14, steps := 3 }
```

The count is still `3`: only the value changed.

A type that supports `<$>` is called a functor, and its method is `map`.
Every monad is a functor, so `<$>` works for `Option`, `Except`, `IO` and `Counted`.
Some functors are not monads: `List` has a `map`, but no `Monad` instance.

```lean
#eval (· * 2) <$> [1, 2, 3] -- [2, 4, 6]
```

## Functions for any monad

A function can ask for "some monad", without saying which one, with the constraint `[Monad m]`.
Its `do` block then works for every monad, each with its own meaning of "and then".

```lean
def twice [Monad m] (step : m Nat) : m Nat := do
  let a ← step
  let b ← step
  return a + b

#eval twice (some 4)                          -- some 8
#eval twice (none : Option Nat)               -- none
#eval twice (Except.ok 5 : Except String Nat) -- Except.ok 10
#eval twice (do tick; return 1 : Counted Nat) -- { value := 2, steps := 2 }
```

The standard library has many functions of this kind.
`List.mapM` runs a step for each element of a list, and chains them all.

```lean
#eval [1, 2, 3].mapM (fun x => if x > 0 then some (x * 10) else none) -- some [10, 20, 30]
#eval [1, 0, 3].mapM (fun x => if x > 0 then some (x * 10) else none) -- none
```

With `Option`, one `none` stops the whole list, because that is what `bind` does for `Option`.

## The monad laws

As with `map`, Lean accepts any `pure` and `bind` of the right types, but users of `do` expect three things, known as the **monad laws**.

1. `pure x >>= f` is the same as `f x`: a step that does nothing special adds nothing before `f`.
2. `step >>= pure` is the same as `step`: it adds nothing after it either.
3. `(step >>= f) >>= g` is the same as `step >>= (fun x => f x >>= g)`: only the order of the steps matters, and not how they are grouped.

In terms of `do` blocks, the laws say that a block can be split into helper functions, or helpers can be written in place, without any change in what the program does.

`Counted` keeps them because adding `0` changes nothing, and because a sum does not depend on how it is grouped.
A `pure` that started the count at `1` would break the first law: every `return` would cost a step.

## `List` is not a monad in Lean

In some languages, lists are the first example of a monad, where "and then" means "for every element".
Lean's `List` has `map` and a function `flatMap` that plays the part of `bind`, but it has no `Monad` instance, so a `do` block cannot have the type `List α`.

```lean
#eval [1, 2, 3].flatMap (fun x => [x, x * 10]) -- [1, 10, 2, 20, 3, 30]
```
