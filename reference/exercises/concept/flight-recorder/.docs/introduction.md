# Introduction

You have written `do` blocks for `Option`, `Except` and `IO`.
In each of them, `let x ← e` does something different: stop at `none`, stop at an error, or run an action.
But the shape is always the same, and that shape has a name: a monad.

## `pure` and `bind`

A monad is a type `m` with two operations:

- `pure : α → m α` wraps a plain value, without any effect: `some x`, `.ok x`, or an action that does nothing and returns `x`.
- `bind : m α → (α → m β) → m β` runs a first step, and passes its result to the function that computes the next step.

For `Option`, `bind` stops when the first step is `none`:

```lean
#eval (some 4).bind (fun x => some (x + 1)) -- some 5
#eval (none : Option Nat).bind (fun x => some (x + 1)) -- none
```

`>>=` is an operator for `bind`.

```lean
#eval some 3 >>= (fun x => if x > 2 then some (x * 10) else none) -- some 30
```

A `do` block is a more readable way to write a chain of `bind`s.
These two functions are the same:

```lean
def addBoth (a b : Option Nat) : Option Nat :=
  a >>= (fun x => b >>= (fun y => pure (x + y)))

def addBoth' (a b : Option Nat) : Option Nat := do
  let x ← a
  let y ← b
  return x + y

#eval addBoth (some 1) (some 2)  -- some 3
#eval addBoth' (some 1) (some 2) -- some 3
```

## The `Monad` class

`Monad` is a type class.
`Option`, `Except ε` and `IO` all have an instance, and so does `Id`, the monad with no effect at all, which you met as `Id.run do`.
Any type with a `Monad` instance can be used with `do`.

## Writing your own monad

Here is a type that counts the steps of a computation:

```lean
structure Counted (α : Type) where
  value : α
  steps : Nat
  deriving Repr

instance : Monad Counted where
  pure x := { value := x, steps := 0 }
  bind m f :=
    let next := f m.value
    { value := next.value, steps := m.steps + next.steps }

def tick : Counted Unit := { value := (), steps := 1 }

def addThree (n : Nat) : Counted Nat := do
  tick
  tick
  tick
  return n + 3

#eval addThree 10 -- { value := 13, steps := 3 }
```

A line like `tick` is a step with no interesting result.
Its type is `Counted Unit`: `Unit` is a type with a single value, written `()`, used where there is nothing to return.
A step that returns a value needs a name, as in `let x ← step`, or `let _ ← step` to throw the value away.

## `Functor` and `<$>`

Every monad is also a functor: a type with `map`.
Some functors are not monads: `List` has a `map`, but no `Monad` instance.
`f <$> x` applies `f` to the value inside `x`, without changing the effect.

```lean
#eval (· + 1) <$> some 3          -- some 4
#eval (· * 2) <$> [1, 2, 3]       -- [2, 4, 6]
#eval (· + 1) <$> addThree 10     -- { value := 14, steps := 3 }
```
