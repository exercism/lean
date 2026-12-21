# About

Tasks that only compute cannot disturb each other, because values never change.
A ref is the one thing that does change.
As soon as two tasks share a ref, each of them may replace the value while the other one is in the middle of using it.

This concept shows what goes wrong, and the two tools that put it right: **atomic operations** for small steps, and **locks** for larger ones.

## A race

This function starts several tasks that all add to one counter.
Each task reads the counter, and then writes back one more.

```lean
def countBadly (workers rounds : Nat) : IO Nat := do
  let counter ← IO.mkRef 0
  let tasks ← (List.range workers).mapM fun _ => IO.asTask do
    for _ in [0:rounds] do
      let count ← counter.get
      counter.set (count + 1)
  for task in tasks do
    let _ ← IO.wait task
  counter.get

#eval countBadly 8 10000 -- another number on every run, and rarely 80000
```

Eight tasks add one, ten thousand times each, so the result should be `80000`.
It almost never is.

The reason is the gap between the `get` and the `set`.
Adding one looks like a single step, but it is two, and another task can get its turn in between.
Here are two tasks that each want to add one to a counter that holds `5`:

| Step | Task A         | Task B         | Counter |
| ---- | -------------- | -------------- | ------- |
| 1    | reads `5`      |                | `5`     |
| 2    |                | reads `5`      | `5`     |
| 3    | writes `5 + 1` |                | `6`     |
| 4    |                | writes `5 + 1` | `6`     |

Two additions happened, and the counter only moved by one.
Task B computed its result from a value that was already out of date, and its write wiped out the work of task A.

This is called a **race**: the result depends on which task happens to run when.
Races are a nasty kind of mistake.
The program compiles, it often gives the right answer when you try it, and it fails now and then, when the timing is unlucky.

## Atomic operations

The cure is to close the gap.
An **atomic** operation happens in one step, as far as every other task can tell: no task can come in between its read and its write.
The word comes from the Greek for "cannot be cut".

On a ref, `modify`, `modifyGet` and `swap` are atomic.

```lean
def countWell (workers rounds : Nat) : IO Nat := do
  let counter ← IO.mkRef 0
  let tasks ← (List.range workers).mapM fun _ => IO.asTask do
    for _ in [0:rounds] do
      counter.modify (· + 1)
  for task in tasks do
    let _ ← IO.wait task
  counter.get

#eval countWell 8 10000 -- 80000
```

The only change is that `get` and `set` became one `modify`.
In the table above, task B can no longer read between the read and the write of task A, so no addition is lost.

`modifyGet` also covers a decision that depends on the old value.
Its function sees the value, and returns both an answer and the new value, all in one step.

This action hands out seats.
However many tasks ask at the same time, the last seat goes to exactly one of them.

```lean
def takeSeat (seats : IO.Ref Nat) : IO Bool :=
  seats.modifyGet fun free =>
    if free == 0 then (false, 0) else (true, free - 1)

def lastSeat : IO (Bool × Bool) := do
  let seats ← IO.mkRef 1
  let first ← takeSeat seats
  let second ← takeSeat seats
  return (first, second)

#eval lastSeat -- (true, false)
```

A version with `get`, an `if`, and then `set` would have the same gap as `countBadly`: two tasks could both see one free seat, and both take it.

## Locks

An atomic operation is one pure function on one ref.
Some steps are larger than that: several values that must change together, or a change with some other work in the middle.

For those, the tool is a **lock**, also called a **mutex**, which is short for "mutual exclusion".
Think of a room with one key.
Whoever holds the key may go in, and everybody else waits at the door until the key comes back.

`Std.Mutex α` is such a room, with a value of type `α` inside.
Mutexes are in the module `Std.Sync.Mutex`, which `import Std` brings in as well.

- `Std.Mutex.new` creates a mutex around a first value.
- `atomically` takes the key, runs a block, and gives the key back.

Inside the block, the value is read and written with `get`, `set`, `modify` and `modifyGet`, as in a `StateM` computation.
A task that reaches `atomically` while another task holds the lock waits for its turn.

```lean
import Std.Sync.Mutex

structure Roll where
  count : Nat
  names : List String
  deriving Repr

def sign (roll : Std.Mutex Roll) (name : String) : IO Nat :=
  roll.atomically do
    let current ← get
    set { current with count := current.count + 1, names := current.names ++ [name] }
    return current.count + 1

def signTwice : IO (Nat × Nat × Roll) := do
  let roll ← Std.Mutex.new { count := 0, names := [] }
  let first ← sign roll "Ada"
  let second ← sign roll "Bo"
  return (first, second, ← roll.atomically get)

#eval signTwice -- (1, 2, { count := 2, names := ["Ada", "Bo"] })
```

The block of `sign` has a `get` and then a `set`, the very pattern that failed before.
Here it is safe, because the whole block runs with the lock held: no other task can enter between the two.

The count and the names change together.
No task ever sees a roll with a new count and the old names.

~~~~exercism/caution
A lock protects what happens inside one block, and nothing more.
A check in one `atomically` block and the change that depends on it in a second block are a race again: between the two blocks, the key is back at the door, and another task can take it.
Keep a check and its change in the same block.
~~~~

A block can also run `IO` actions.
Everyone else waits at the door while it does, so a block should be short.

## Deadlocks

Locks bring a problem of their own.
A lock that is never released stops every task that waits for it.

The classic case needs two locks.
One task holds the first and waits for the second, while another task holds the second and waits for the first.
Each waits for the other to let go, and neither ever will.
This is called a **deadlock**, and the program simply hangs.

The simplest way out is to hold only one lock at a time.

The same happens with a single lock, if a block calls `atomically` on the mutex that it already holds: the task waits for a key that is in its own pocket.

## Which one to use

| The step is                                           | Use                      |
| ----------------------------------------------------- | ------------------------ |
| one pure function on one value                        | `modify` or `modifyGet`  |
| several values that change together, or a longer step | a mutex and `atomically` |

## Two locks, and the money in between

Moving an amount from one account to another has two halves: take it out here, and put it in there.
With one mutex for each account, each half is safe, and the whole is not.

```lean
def transfer (source target : Std.Mutex Int) (amount : Int) : IO Unit := do
  source.atomically (modify (· - amount))
  target.atomically (modify (· + amount))
```

Between the two blocks, the amount is in neither account, and a task that adds up both balances at that moment sees money missing.
Holding both locks at once would close the gap, and opens the door to a deadlock, when another task takes the same two locks in the other order.

The simplest cure is one lock around everything that must change together.

```lean
structure Accounts where
  savings : Int
  current : Int
  deriving Repr

def move (bank : Std.Mutex Accounts) (amount : Int) : IO Unit :=
  bank.atomically (modify fun accounts =>
    { savings := accounts.savings - amount, current := accounts.current + amount })

def afterMove : IO Accounts := do
  let bank ← Std.Mutex.new { savings := 10, current := 0 : Accounts }
  move bank 4
  bank.atomically get

#eval afterMove -- { savings := 6, current := 4 }
```

When several locks cannot be avoided, every task must take them in the same order.
Then no task can hold the second lock while it waits for the first.

## Not waiting for a lock

`tryAtomically` runs its block only if the lock is free at that moment.
It returns `none` when another task holds the lock, where `atomically` would wait.

```lean
def tryOnce : IO (Option Nat) := do
  let counter ← Std.Mutex.new 5
  counter.tryAtomically do
    modify (· + 1)
    get

#eval tryOnce -- some 6
```

## Sending values instead of sharing them

Locks and atomics protect a value that several tasks share.
The other way to make tasks work together is to share nothing, and to send values from one task to another.

A **channel** is a queue for that.
One task puts values in with `send`, and another takes them out with `recv`, which waits while the queue is empty.
Channels are in the module `Std.Sync.Channel`.

```lean
import Std.Sync.Channel

def relay : IO (List Nat) := do
  let channel ← Std.Channel.new (α := Nat)
  let sender ← IO.asTask do
    for n in [1, 2, 3] do
      let _ ← channel.sync.send n
  let mut received := []
  for _ in [0:3] do
    received := received ++ [← channel.sync.recv]
  let _ ← IO.wait sender
  return received

#eval relay -- [1, 2, 3]
```

No ref and no lock appear in `relay`, because the two tasks never touch the same value.
`sync` picks the simple, blocking form of `send` and `recv`.

## Which tool is cheapest

| Tool                              | Cost                                          |
| --------------------------------- | --------------------------------------------- |
| a pure task, with no shared ref   | nothing: there is no race to prevent          |
| `modify` and `modifyGet` on a ref | very little: no task ever waits for long      |
| a mutex                           | tasks queue up, and only one works at a time  |
| a channel                         | a queue, and tasks that wait when it is empty |

The first row is the one to aim for.
A program whose tasks compute values, and that combines the results at the end, needs none of the tools of this concept.
