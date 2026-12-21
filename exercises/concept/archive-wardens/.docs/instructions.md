# Instructions

The archive has keepers of its own: brass automata no taller than a chair, which have swept its floors and stood at its doors since the Builders left.
Brann cannot leave such a thing alone, and after an hour with one of them on its back he knows how they are made.
Every warden is built on the same frame, and each kind adds parts of its own.

The exercise file already defines the frame, with the function that weighs it, and two classes:

```lean
structure Frame where
  name : String
  springs : Nat := 2
  deriving Repr, BEq

def Frame.weight (frame : Frame) : Nat :=
  10 + 3 * frame.springs

class Warden (α : Type) where
  frame : α → Frame
  duty : α → String
  report : α → String := fun warden => s!"{(frame warden).name}: {duty warden}"

class Guard (α : Type) extends Warden α where
  strength : α → Nat
  challenge : α → String := fun guard => s!"{(Warden.frame guard).name} bars the way"
```

Every `Warden` has a frame and a duty, and reports on its duty when it is asked.
A `Guard` is a warden that also has a strength, and that challenges whoever comes near.

## 1. Build the wardens

Define two structures that extend `Frame`:

- `Sweeper`, with the number of its brooms, `brooms` (a `Nat`),
- `Sentry`, with the number of paces that it can reach, `reach` (a `Nat`).

The tests show values of both types and compare them with `==`, so both need `deriving Repr, BEq`.

The examples below use these two wardens:

```lean
def dust : Sweeper := { name := "Dust", brooms := 3 }
def bolt : Sentry := { name := "Bolt", springs := 5, reach := 4 }
```

```lean
#eval dust.springs -- 2
#eval bolt.toFrame -- { name := "Bolt", springs := 5 }
```

## 2. Reinforce a sentry

Define `Sentry.reinforce`, a function that takes a sentry.
It returns the sentry with one more spring and twice the reach.

```lean
#eval bolt.reinforce
-- { toFrame := { name := "Bolt", springs := 6 }, reach := 8 }
#eval ({ name := "Pin", reach := 1 } : Sentry).reinforce
-- { toFrame := { name := "Pin", springs := 3 }, reach := 2 }
```

## 3. Find the lighter frame

Define `lighter`, a function with two parameters:

1. a sweeper,
2. a sentry.

It returns the frame of the one whose frame weighs less, and the frame of the sweeper when both weigh the same.

```lean
#eval lighter dust bolt                                 -- { name := "Dust", springs := 2 }
#eval lighter { name := "Mop", springs := 9, brooms := 1 } bolt -- { name := "Bolt", springs := 5 }
```

## 4. Put the sweepers to work

Complete the `Warden` instance for `Sweeper`.
The frame of a sweeper is the frame that it is built on.
Its duty is `"sweeps with <brooms> brooms"`.

```lean
#eval Warden.duty dust   -- "sweeps with 3 brooms"
#eval Warden.report dust -- "Dust: sweeps with 3 brooms"
```

## 5. Post the sentries

Complete the `Guard` instance for `Sentry`.
The frame of a sentry is the frame that it is built on.
Its duty is `"guards <reach> paces"`, and its strength is the number of its springs times its reach.
A sentry does not report like other wardens: its report is `"Sentry <name> reporting"`.

```lean
#eval Guard.strength bolt  -- 20
#eval Warden.report bolt   -- "Sentry Bolt reporting"
#eval Guard.challenge bolt -- "Bolt bars the way"
```

## 6. Call the roll

Define `rollCall`, a function with two parameters:

1. a list of guards, all of the same type, which can be any type with a `Guard` instance,
2. the strength that a guard needs.

It returns the reports of the guards that have at least that strength, in the order of the list.

```lean
#eval rollCall [bolt, { name := "Pin", reach := 1 }] 2  -- ["Sentry Bolt reporting", "Sentry Pin reporting"]
#eval rollCall [bolt, { name := "Pin", reach := 1 }] 10 -- ["Sentry Bolt reporting"]
```
