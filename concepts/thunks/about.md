# About

Lean computes the arguments of a function before it calls the function, as Python, JavaScript and Java do.
Most of the time, that is what you want.
Sometimes it is a waste: an argument can take long to compute, and the function may never look at it.
And sometimes it is impossible: a list that goes on for ever cannot be computed in full before it is used.

A **thunk** is a computation that is wrapped up and set aside, to be run later, and only if somebody asks for its result.
Think of a sealed envelope with instructions inside: writing "count the stock" on a card takes a moment, and the counting only happens if the envelope is opened.

## Work that may not be needed

This function returns a price that is known, or an estimate when there is none.

```lean
def priceOf (known : Option Nat) (estimate : Nat) : Nat :=
  match known with
  | some price => price
  | none => estimate
```

Suppose that `appraise` is a slow function.
In `priceOf (some 3) (appraise 5)`, the estimate is an argument, so it is computed before `priceOf` starts, however long that takes.
Then `priceOf` finds the known price, and throws the estimate away.

The way out is to pass the instructions in place of the result.
A function that ignores its argument is such a set of instructions: nothing in its body runs until it is called.

```lean
def priceOrAsk (known : Option Nat) (estimate : Unit → Nat) : Nat :=
  match known with
  | some price => price
  | none => estimate ()

#eval priceOrAsk (some 3) (fun _ => 10 * 10) -- 3
#eval priceOrAsk none (fun _ => 10 * 10)     -- 100
```

`Unit` is a type with a single value, written `()`.
A function of type `Unit → Nat` has nothing to learn from its argument: it only exists to be called later.
In the first line it is never called, so the multiplication never happens.

## `Thunk`

Lean has a type for this pattern: a `Thunk α` is a delayed value of type `α`.

- `Thunk.mk` makes a thunk from a function that takes `()`.
- `get` asks for the value, which is called **forcing** the thunk.

```lean
def answer : Thunk Nat := Thunk.mk fun _ => 6 * 7

#eval answer.get -- 42
```

A thunk is better than a bare function in two ways.
Its type says what it is for.
And it **remembers**: the first `get` runs the computation and stores the result, and every later `get` returns the stored result at once.
So the work of a thunk is done once at most, however many times it is forced.

```lean
def priceOrThunk (known : Option Nat) (estimate : Thunk Nat) : Nat :=
  match known with
  | some price => price
  | none => estimate.get

#eval priceOrThunk none (Thunk.mk fun _ => 10 * 10) -- 100
```

## Thunks without `Thunk.mk`

Where Lean expects a `Thunk α` and finds an expression of type `α`, it wraps the expression for you.
The expression is not computed at that point: it goes into the thunk as it is.

```lean
def appraise (carats : Nat) : Nat := carats * 100

#eval priceOrThunk (some 3) (appraise 5) -- 3
#eval priceOrThunk none (appraise 5)     -- 500
```

In the first line, `appraise 5` is never computed.
The call looks like the one of `priceOf`, and behaves like the one of `priceOrAsk`: the type of the parameter makes the difference.

~~~~exercism/caution
An expression with an operator needs its type before Lean can wrap it.
`priceOrThunk none (10 * 10)` is an error, and `priceOrThunk none (10 * 10 : Nat)` works.
~~~~

## A list that is built on demand

A thunk can also sit inside a value.
That is the way to describe data that is too long to build in full, or that has no end at all.

Take the tickets of a machine that never runs out: `100`, `101`, `102`, and so on.
A `List Nat` cannot hold them, because every element of a list exists before the list is used.
With a thunk for the rest, only the first ticket has to exist.

```lean
inductive Tickets where
  | soldOut
  | ticket (number : Nat) (later : Thunk Tickets)
  deriving Nonempty
```

A value of this type is either the end, or one number together with the instructions for everything that follows.

To read such a value, match on it, and force the thunk when you want to go one step further.

```lean
def firstTickets : Nat → Tickets → List Nat
  | 0, _ => []
  | _, .soldOut => []
  | count + 1, .ticket number later => number :: firstTickets count later.get
```

`later.get` produces the next `Tickets` value, and no more than that: its own `later` is a thunk again, which stays closed until the next round.

## Without an end

To build the endless supply, a function calls itself for the rest.

```lean
partial def ticketsFrom (number : Nat) : Tickets :=
  .ticket number (ticketsFrom (number + 1))

#eval firstTickets 3 (ticketsFrom 100) -- [100, 101, 102]
```

The recursive call stands where a `Thunk Tickets` is expected, so Lean wraps it, and it does not run.
`ticketsFrom 100` returns at once, with the ticket `100` and a sealed envelope that says "continue from `101`".

| what is asked                           | what runs                                    |
| --------------------------------------- | -------------------------------------------- |
| `ticketsFrom 100`                       | one step: ticket `100`, and a thunk          |
| the first `later.get` in `firstTickets` | `ticketsFrom 101`: ticket `101`, and a thunk |
| the second `later.get`                  | `ticketsFrom 102`: ticket `102`, and a thunk |
| nothing more                            | the thunk for `103` onward is never forced   |

Two keywords make the definition possible.

- `partial`, from the `termination` concept, because this recursion has no base case, on purpose.
- `deriving Nonempty` on the type, because `partial` only accepts a function whose result type is known to have at least one value.
  Like `deriving Repr`, it is a line below the type that asks Lean to work something out, and here Lean finds `soldOut`.

A function that turns one such value into another does the same: it does one step, and leaves its recursive call in a thunk.
It needs no `partial`, because each call is on a part of the argument.

```lean
def doubled : Tickets → Tickets
  | .soldOut => .soldOut
  | .ticket number later => .ticket (2 * number) (doubled later.get)

#eval firstTickets 3 (doubled (ticketsFrom 100)) -- [200, 202, 204]
```

`doubled` is given an endless value, and returns at once.
The doubling happens ticket by ticket, as far as `firstTickets` asks.

~~~~exercism/caution
An endless value is fine as long as you ask for a finite part of it.
A function that wants all of it, such as one that counts the tickets of `ticketsFrom 100`, never returns.
~~~~

## How often does it run?

`dbg_trace` prints a message each time the code below it runs, which makes the difference between a function and a thunk visible.
The two functions below ask three times for the same delayed value.

```lean
def slow (n : Nat) : Nat :=
  dbg_trace "computing {n}"
  n * 2

def askFunction (work : Unit → Nat) : Nat := Id.run do
  let mut total := 0
  for _ in [0:3] do
    total := total + work ()
  return total

def askThunk (work : Thunk Nat) : Nat := Id.run do
  let mut total := 0
  for _ in [0:3] do
    total := total + work.get
  return total

def withFunction (n : Nat) : Nat := askFunction (fun _ => slow n)
def withThunk (n : Nat) : Nat := askThunk (slow n)

#eval withFunction 6
-- computing 6
-- computing 6
-- computing 6
-- 36

#eval withThunk 6
-- computing 6
-- 36
```

The function is run at every call, and the thunk once.

~~~~exercism/note
Counting runs in this way has its limits, because the compiler is free to avoid work that it can see is repeated or useless.
It merges two identical calls in one expression, such as `work () + work ()`, and it may skip an argument that an inlined function never uses.
What you can rely on is the direction: a thunk never runs more than once, and never runs if nobody forces it.
~~~~

## `Unit → α` or `Thunk α`

|                            | `Unit → α`    | `Thunk α`                                                     |
| -------------------------- | ------------- | ------------------------------------------------------------- |
| is made with               | `fun _ => e`  | `Thunk.mk fun _ => e`, or `e` alone where a thunk is expected |
| is run with                | `f ()`        | `t.get`                                                       |
| runs                       | at every call | at the first `get` only                                       |
| keeps its result in memory | no            | yes, as long as the thunk lives                               |

The library uses both.
`Task.spawn`, and the methods `seq` and `orElse` behind `<*>` and `<|>`, take a `Unit → α`, because they call it once at most anyway.

## Laziness that is already there

A few things in Lean were lazy all along.

- `if c then a else b` only computes the branch that is chosen.
- `a && b` and `a || b` do not compute `b` when `a` settles the answer.
- `opt.getD fallback` does not compute the fallback for a `some`.
- `a <|> b` does not compute `b` when `a` succeeds.

`if` is part of the language.
`&&`, `||` and `getD` are ordinary functions that the compiler is told to expand in place, at every call, which is how their second argument escapes being computed first.
`<|>` is notation that puts `b` into a function, `fun _ => b`, before it calls `orElse`.

## More operations on thunks

| Expression     | Meaning                                                    |
| -------------- | ---------------------------------------------------------- |
| `Thunk.pure 3` | a thunk whose value is known already                       |
| `t.map f`      | a thunk that forces `t` and applies `f`, when it is forced |
| `t.bind f`     | the same for a function `f` that returns a thunk           |

```lean
#eval (Thunk.pure 3).get       -- 3
#eval (answer.map (· + 1)).get -- 43
```

`map` forces nothing by itself: it builds a new thunk around the old one.

## Sharing

A thunk inside a value is forced once for everybody who holds that value.
When two parts of a program read the same `Tickets`, the first one that reaches a ticket computes it, and the other finds it there.

This is also the cost of laziness.
As long as the first cell of a long lazy list is in use, every cell that was ever forced stays in memory behind it.
A program that walks far along an endless list should let go of the beginning.

## When a `let` is too early

The coercion wraps the expression that is written at the place of the thunk.
An expression that is bound with `let` first is an ordinary value, computed at the `let`.

```lean
def early (known : Option Nat) : Nat :=
  let estimate := appraise 5
  priceOrThunk known estimate

def late (known : Option Nat) : Nat :=
  priceOrThunk known (appraise 5)
```

In `early`, what is wrapped is the name `estimate`, whose value exists already.
In `late`, the call itself is wrapped.

For a recursive call, the difference is between a function that returns and one that never does.
With `let rest := ticketsFrom (number + 1)` above the constructor, `ticketsFrom` would call itself without end before it could build its first ticket.

## Other ways to an endless sequence

A thunk in a constructor is the most direct way to a lazy list, and not the only one.

- A function from a position to an element, `Nat → α`, describes an endless sequence with no data at all.
  It suits sequences where an element is easy to compute from its index.
- A state and a step function, `σ` and `σ → α × σ`, describe a sequence by how to get from one element to the next.
  The iterators of the standard library (`Std.Iter`) work in this way.

Neither remembers what it has computed, which is where the thunk differs.
