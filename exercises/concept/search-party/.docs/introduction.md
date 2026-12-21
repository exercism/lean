# Introduction

A program does one thing at a time, unless it says otherwise.
A task is a computation that runs in the background, on another thread, while the rest of the program goes on.
Computers have several cores, so two tasks can truly run at the same time.

## Tasks

`Task.spawn` starts a task.
It takes a function from `Unit`, so that the computation does not start too early.
The type of the result is `Task α`, where `α` is the type of the value that the computation gives.
`get` waits until the task has finished, and returns that value.

```lean
def slowSum (limit : Nat) : Nat :=
  (List.range limit).foldl (· + ·) 0

def background : Task Nat :=
  Task.spawn fun _ => slowSum 1000

#eval background.get -- 499500
```

Values never change in Lean, so a task of a pure function cannot disturb another one.
Whichever task finishes first, the results are always the same.

## Many tasks

Tasks pay off when there are several of them.
The pattern has two steps: first start every task, then wait for each.

```lean
def sums (limits : List Nat) : List Nat :=
  let tasks := limits.map fun limit => Task.spawn fun _ => slowSum limit
  tasks.map Task.get

#eval sums [10, 100, 1000] -- [45, 4950, 499500]
```

The results come in the order of the list, whichever task finishes first.
A function that waits for each task before it starts the next one gives the same answer, but does one thing at a time.

## Working with the result

`Task.map` builds a task from another one: it applies a function to the result once it is there.
Nothing waits: the new task is returned at once.

```lean
def described : Task String :=
  background.map fun sum => s!"the sum is {sum}"

#eval described.get -- "the sum is 499500"
```

`Task.mapList` does the same with the results of a whole list of tasks.

```lean
def total (tasks : List (Task Nat)) : Task Nat :=
  Task.mapList (fun results => results.foldl (· + ·) 0) tasks

#eval (total [background, Task.spawn fun _ => slowSum 10]).get -- 499545
```

`Task.pure` wraps a value that is already there as a finished task.

```lean
#eval (total [Task.pure 3, Task.pure 8]).get -- 11
```

## Tasks of actions

`IO.asTask` starts an `IO` action as a task.
An action can throw an error, so the result of the task is an `Except IO.Error α`.
`IO.wait` is `get` as an action, and `IO.ofExcept` turns the `Except` back into a value or a thrown error.

```lean
def twoMessages : IO String := do
  let first ← IO.asTask (pure "north")
  let second ← IO.asTask (pure "south")
  let a ← IO.ofExcept (← IO.wait first)
  let b ← IO.ofExcept (← IO.wait second)
  return s!"{a} and {b}"

#eval twoMessages -- "north and south"
```

`IO.asTask` and `IO.wait` never throw, and their types say so: they are `BaseIO` actions, the `IO` actions that cannot fail.
A `BaseIO` action works wherever an `IO` action does.
A `do` block that starts with one needs a type, though, as the signature of `twoMessages` gives: without it, Lean takes the whole block for a `BaseIO` action.

An error stays inside its task until someone looks at the result, so one failed task does not stop the others.

```lean
def outcome (action : IO Nat) : IO String := do
  let task ← IO.asTask action
  match ← IO.wait task with
  | .ok value => return s!"got {value}"
  | .error e => return s!"failed: {e}"

#eval outcome (pure 4) -- "got 4"
#eval outcome (throw (IO.userError "no light")) -- "failed: no light"
```

Unlike pure tasks, actions that run at the same time can get in each other's way: two tasks that print, or that write to the same file, do so in an order that nobody chose.

## Is it done yet?

`IO.hasFinished` says whether a task has finished, and never waits.
`IO.sleep` pauses the current task for a number of milliseconds.

```lean
def peek : IO (Bool × Bool) := do
  let nap ← IO.asTask (IO.sleep 200)
  let before ← IO.hasFinished nap
  let _ ← IO.wait nap
  let after ← IO.hasFinished nap
  return (before, after)

#eval peek -- (false, true)
```

## Promises

A promise is a task whose result does not come from a computation: someone hands it in later.
`IO.Promise.new` creates one, `result!` is its task, and `resolve` supplies the value.
Whoever waits for the task goes on as soon as the promise is resolved, which makes a promise a signal between tasks.
Every promise has to be resolved: `result!` panics if the promise is thrown away without a value.

```lean
def signal : IO String := do
  let ready ← IO.Promise.new (α := String)
  let waiter ← IO.asTask do
    let word ← IO.wait ready.result!
    return s!"heard {word}"
  ready.resolve "go"
  IO.ofExcept (← IO.wait waiter)

#eval signal -- "heard go"
```
