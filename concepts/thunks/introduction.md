# Introduction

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
