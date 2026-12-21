# Introduction

Tasks that only compute cannot disturb each other.
Tasks that share a ref can: each of them may change the value while another one is in the middle of using it.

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

Between the `get` and the `set` of one task, other tasks get their turn.
Two tasks that read the same count both write the same new count, and one step is lost.
This is a race: the result depends on which task happens to run when.

## Atomic operations

An atomic operation happens in one step: no other task can come in between.
`modify`, `modifyGet` and `swap` are atomic, so they read and write a ref safely.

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

`modifyGet` also covers a decision that depends on the old value, since its function sees that value and gives both the answer and the new value.
This action hands out the last of a number of seats exactly once, however many tasks ask at the same time.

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

## Locks

An atomic operation is one pure function on one ref.
When a step is larger than that, the tool is a lock: `Std.Mutex α` holds a value of type `α` that only one task at a time can touch.
Mutexes are in the module `Std.Sync.Mutex`, which `import Std` brings in as well.
`Std.Mutex.new` creates one, and `atomically` runs a block with the lock held.
Inside the block, the value is read and written with `get`, `set`, `modify` and `modifyGet`, as in a `StateM` computation.
A task that reaches `atomically` while another one holds the lock waits for its turn.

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

The count and the names change together: no task ever sees a roll with a new count and the old names.
A check and the change that depends on it belong in the same `atomically` block, for the same reason: between two blocks, other tasks get their turn.

A block can also run `IO` actions.
Everyone else waits while it does, so a block should be short.

## Deadlocks

A lock that is never released stops every task that waits for it.
The classic case needs two locks: one task holds the first and waits for the second, while another holds the second and waits for the first.
Neither can go on, and the program hangs.
The simplest way out is to hold only one lock at a time.
The same happens with one lock, if a block calls `atomically` on the mutex that it already holds.
