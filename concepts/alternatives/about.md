# About

Suppose you want to call a friend.
You try the mobile number first.
If you do not have one, you try the number at home, and if you do not have that either, you give up.

Programs do this all the time: read a setting from a file, or else take the default; look in the cache, or else ask the server.
Each try may fail, and the next one is only needed when it does.

Here are two phone books that give a number for some names, and a function that tries one and then the other:

```lean
def mobile (name : String) : Option String :=
  if name == "Ada" then some "555-0101" else none

def home (name : String) : Option String :=
  if name == "Ada" then some "555-0199"
  else if name == "Bo" then some "555-0142"
  else none

def reach (name : String) : Option String :=
  match mobile name with
  | some number => some number
  | none => home name

#eval reach "Ada" -- some "555-0101"
#eval reach "Bo"  -- some "555-0142"
#eval reach "Cy"  -- none
```

The `match` says nothing about phones.
It only says: take the first answer if there is one, or else the second.
That pattern has an operator, `<|>`, and the types that support it, together with a few more tools, are called **alternatives**.

## `<|>`: or else

Read `a <|> b` as "`a`, or else `b`".
For options, it is `a` when `a` holds a value, and `b` otherwise.

```lean
def reach' (name : String) : Option String :=
  mobile name <|> home name

#eval reach' "Ada" -- some "555-0101"
#eval reach' "Bo"  -- some "555-0142"
#eval reach' "Cy"  -- none
```

These are all the cases for two options:

| `a`      | `b`      | `a <\|> b` |
| -------- | -------- | ---------- |
| `some 1` | `some 2` | `some 1`   |
| `some 1` | `none`   | `some 1`   |
| `none`   | `some 2` | `some 2`   |
| `none`   | `none`   | `none`     |

The first success wins, and the result fails only when every try has failed.
A chain can be as long as you like, and it is read from left to right.

```lean
#eval mobile "Cy" <|> home "Cy" <|> some "no number" -- some "no number"
#eval "x".toNat? <|> "12".toNat? <|> "7".toNat?      -- some 12
```

~~~~exercism/note
The right side of `<|>` is only computed when the left side has failed.
So it costs nothing to put an expensive try last: when an earlier one succeeds, the expensive one never runs.
~~~~

## `failure`

`none` is the option that holds no answer.
`failure` is the general name for it: the try that always fails, for any type that has one.
For `Option`, `failure` is `none`.

```lean
#eval (failure : Option Nat)            -- none
#eval (failure <|> some 3 : Option Nat) -- some 3
#eval (some 3 <|> failure : Option Nat) -- some 3
```

Next to `<|>`, `failure` behaves like `0` next to `+`: it changes nothing.
That makes it the right starting point when there is nothing to try yet.

## `guard`

Very often, a try fails because a condition does not hold.
`guard` turns a condition into a step of a `do` block: when the condition holds, the block goes on, and when it does not, the block fails right there.

```lean
def half (n : Nat) : Option Nat := do
  guard (n % 2 == 0)
  return n / 2

#eval half 10 -- some 5
#eval half 7  -- none
```

There is no magic in it.
`guard condition` is `pure ()` when the condition holds, and `failure` when it does not.
You know already that a `none` in the middle of a `do` block ends the block with `none`, and `guard` only uses that.

A block can have several guards, between other steps.
Each one reads like a requirement, and the code after it may rely on it.

```lean
def share (total people : Nat) : Option Nat := do
  guard (people > 0)
  guard (total % people == 0)
  return total / people

#eval share 12 4 -- some 3
#eval share 12 5 -- none
#eval share 12 0 -- none
```

`guard` and `<|>` work well together: each try states its own requirements, and `<|>` picks the first try whose requirements hold.

```lean
def child (age : Nat) : Option String := do
  guard (age < 12)
  return "child ticket"

def senior (age : Nat) : Option String := do
  guard (age ≥ 65)
  return "senior ticket"

def discount (age : Nat) : Option String :=
  child age <|> senior age

#eval discount 8  -- some "child ticket"
#eval discount 70 -- some "senior ticket"
#eval discount 30 -- none
```

~~~~exercism/note
In some languages, a "guard" is an extra condition on a pattern, and Lean's `match` has none of those.
`guard` here is an ordinary function, and it has nothing to do with `match`.
~~~~

## The `Alternative` class

A type with `failure` and `<|>` is an instance of the class `Alternative`.
The method behind `<|>` is called `orElse`.

`Alternative` extends `Applicative`, so an alternative is an applicative with two more methods.
A monad is an applicative already, so a type with a `Monad` instance only needs the two new methods.

To write an instance, answer two questions.

1. What does a failure look like when nothing has been tried yet?
2. When the first try has failed, what does the result keep of it?

`Option` keeps nothing of a failed try.
Here is a type that keeps a little: a search that remembers in how many places it has looked in vain.

```lean
inductive Search (α : Type) where
  | found (value : α)
  | missed (places : Nat)
  deriving Repr

instance : Monad Search where
  pure value := .found value
  bind search next :=
    match search with
    | .found value => next value
    | .missed places => .missed places
```

The `Monad` instance makes `Search` an applicative, and lets `do` blocks work with it.
Now the two answers.
A search that has not started has looked in `0` places.
When two searches both come back empty, the places add up.

```lean
instance : Alternative Search where
  failure := .missed 0
  orElse first second :=
    match first with
    | .found value => .found value
    | .missed places =>
      match second () with
      | .found value => .found value
      | .missed more => .missed (places + more)

def drawer : Search String := .missed 1
def shelves : Search String := .missed 3
def coat : Search String := .found "keys"

#eval drawer <|> shelves <|> coat -- Search.found "keys"
#eval drawer <|> shelves          -- Search.missed 4
```

As with `seq`, the second argument of `orElse` is a function that takes `()`.
The instance only calls it, with `second ()`, in the case where the first try has failed, and that is how the right side of `<|>` stays uncomputed when it is not needed.

`guard` is written with `pure` and `failure` only, so it works for `Search` without one more line.

```lean
def evenOnly (n : Nat) : Search Nat := do
  guard (n % 2 == 0)
  return n

#eval evenOnly 4 -- Search.found 4
#eval evenOnly 3 -- Search.missed 0
```

## Functions for any alternative

A function can ask for `[Alternative f]`, and then work for every alternative.
This one turns a try that may fail into one that never does.

```lean
def maybe {f : Type → Type} [Alternative f] {α : Type} (attempt : f α) : f (Option α) :=
  some <$> attempt <|> pure none

#eval maybe (some 3)            -- some (some 3)
#eval maybe (none : Option Nat) -- some none
#eval maybe coat                -- Search.found (some "keys")
#eval maybe drawer              -- Search.found none
```

Read the definition from the left.
`some <$> attempt` wraps the answer in `some`, if there is an answer.
Or else, `pure none` succeeds with `none`.
So the result always succeeds, and the option inside it tells whether the try did.

## And, or

`<*>` and `<|>` both combine two values that may have failed, and they are easy to tell apart.

| `a` and `b` are…          | `f <$> a <*> b` | `a <\|> b`         |
| ------------------------- | --------------- | ------------------ |
| two successes             | succeeds        | succeeds, with `a` |
| a success, then a failure | fails           | succeeds, with `a` |
| a failure, then a success | fails           | succeeds, with `b` |
| two failures              | fails           | fails              |

`<*>` needs every part: it is the "and" of values that may be missing.
`<|>` needs one part: it is the "or".

## Other types that can fail

`<|>` is not only for options.
For `Except`, a failure is an error, and `<|>` moves on to the second try when the first one gives an error.

```lean
def number (text : String) : Except String Nat :=
  match text.toNat? with
  | some n => .ok n
  | none => .error s!"{text} is not a number"

#eval number "12" <|> number "x" -- Except.ok 12
#eval number "x" <|> number "7"  -- Except.ok 7
#eval number "x" <|> number "y"  -- Except.error "y is not a number"
```

When both fail, the result is the error of the last try.

The same goes for `IO`, where `<|>` is a short `try … catch`: if the first action throws, the second one runs.

```lean
def fragile : IO Nat :=
  throw (IO.userError "no luck")

#eval fragile <|> pure 3 -- 3
```

`Except` has `<|>`, but it is not an `Alternative`.
Its failures need an error to hold, so it has no `failure` that could stand for "nothing tried yet", and no `guard` either.
Lean gives `Except` and `IO` their `<|>` through a smaller class, `OrElse`, which has the operator alone.

## `optional`

The function `maybe` of this concept is in the library, under the name `optional`.

```lean
#eval optional (some 3)            -- some (some 3)
#eval optional (none : Option Nat) -- some none
#eval optional drawer              -- Search.found none
```

## Alternatives with effects

`Option` cannot print or read anything, and `IO` has no `failure`.
The transformer `OptionT` puts the two together: `OptionT IO` is a monad that can perform actions, and that is an alternative as well.

```lean
def lengthOf (text : String) : OptionT IO Nat := do
  guard (text.length > 0)
  IO.println s!"read {text}"
  return text.length

def firstLength : IO (Option Nat) :=
  (lengthOf "" <|> lengthOf "ab").run
```

Running `firstLength` prints `read ab` and returns `some 2`.
The first try fails at its `guard`, before it prints anything.

## What `<|>` must keep

As for functors and monads, users expect a few rules that Lean does not check.

1. `failure <|> a` and `a <|> failure` are both the same as `a`.
2. `(a <|> b) <|> c` is the same as `a <|> (b <|> c)`: only the order of the tries matters.

The second rule is why a chain of `<|>` needs no parentheses.
`Search` keeps both, because adding `0` changes nothing, and a sum does not depend on how it is grouped.
