# Introduction

A program does one thing at a time, unless it says otherwise.
It finishes one line, and then starts the next.

Think of cooking a meal alone: you cannot chop the onions while you stir the sauce.
With a friend in the kitchen, both get done at once, and the meal is ready sooner.
Computers have several processor cores for the same reason, and a program that uses only one of them leaves the others idle.

A **task** is a piece of work that the program hands to somebody else.
It runs in the background, on another **thread**, while the rest of the program goes on.
Doing several things in the same span of time is called **concurrency**.

## Tasks

`Task.spawn` starts a task.
The type of the result is `Task α`, where `α` is the type of the value that the work will give.

A `Task Nat` is not a number.
It is a ticket for a number that is being computed.
`get` hands the ticket in: it waits until the task has finished, and returns the value.

```lean
def slowSum (limit : Nat) : Nat :=
  (List.range limit).foldl (· + ·) 0

def background : Task Nat :=
  Task.spawn fun _ => slowSum 1000

#eval background.get -- 499500
```

`Task.spawn` does not take the computation itself, but a function that performs it: `fun _ => slowSum 1000`.
If it took `slowSum 1000` directly, Lean would compute the sum first, on the spot, and there would be nothing left to do in the background.
The function wraps the work up, so that the task is the one that unwraps it.

Values never change in Lean, so a task that computes a pure function cannot disturb another one.
Whichever task finishes first, the results are always the same.
This makes pure tasks the easy case of concurrency, and Lean a comfortable language for it.

## Many tasks

One task alone saves no time, if the program waits for it straight away.
Tasks pay off when there are several of them.
The pattern has two steps, and their order matters:

1. start every task,
2. then wait for each of them.

```lean
def sums (limits : List Nat) : List Nat :=
  let tasks := limits.map fun limit => Task.spawn fun _ => slowSum limit
  tasks.map Task.get

#eval sums [10, 100, 1000] -- [45, 4950, 499500]
```

After the first line of the body, three tasks are running at the same time.
The second line collects their results, in the order of the list, whichever task finishes first.

~~~~exercism/caution
It is easy to write a function that looks concurrent and is not.
A function that starts a task and waits for it before it starts the next one gives the same answer, but it does one thing at a time, like a cook who invites a friend and then makes them wait in the hall.
No test and no error will tell you, because the result is right: only the time is wasted.
~~~~

## Working with the result

Often the value of a task needs one more step, such as turning a number into a message.
You could wait for the task and then do the step, but then the program stands still while it waits.

`Task.map` attaches the step to the task instead.
It builds a new task, which applies a function to the result once the result is there.
Nothing waits: the new task is returned at once.

```lean
def described : Task String :=
  background.map fun sum => s!"the sum is {sum}"

#eval described.get -- "the sum is 499500"
```

`Task.mapList` does the same with the results of a whole list of tasks: its function receives all of them, as a list.

```lean
def total (tasks : List (Task Nat)) : Task Nat :=
  Task.mapList (fun results => results.foldl (· + ·) 0) tasks

#eval (total [background, Task.spawn fun _ => slowSum 10]).get -- 499545
```

`Task.pure` wraps a value that is already there as a finished task.
It is handy where a task is expected, and there is no work to do.

```lean
#eval (total [Task.pure 3, Task.pure 8]).get -- 11
```

## Tasks of actions

So far, the tasks computed pure values.
`IO.asTask` starts an `IO` action as a task.

An action can throw an error, and the error cannot simply fly out of a background task: there may be nobody there to catch it.
So the result of the task is an `Except IO.Error α`: either the value, or the error that was thrown.

`IO.wait` is `get` as an action, and `IO.ofExcept` turns the `Except` back into a value, or throws the error at last.

```lean
def twoMessages : IO String := do
  let first ← IO.asTask (pure "north")
  let second ← IO.asTask (pure "south")
  let a ← IO.ofExcept (← IO.wait first)
  let b ← IO.ofExcept (← IO.wait second)
  return s!"{a} and {b}"

#eval twoMessages -- "north and south"
```

The pattern is the same as before: both tasks are started, and only then does the function wait for them.

~~~~exercism/note
`IO.asTask` and `IO.wait` never throw, and their types say so: they are `BaseIO` actions, the `IO` actions that cannot fail.
A `BaseIO` action works wherever an `IO` action does.

A `do` block that starts with one needs a type, though, as the signature of `twoMessages` gives.
Without it, Lean takes the whole block for a `BaseIO` action, and complains about the first line that can fail.
~~~~

An error stays inside its task until someone looks at the result.
So one failed task does not stop the others, and the program decides what to do about each.

```lean
def outcome (action : IO Nat) : IO String := do
  let task ← IO.asTask action
  match ← IO.wait task with
  | .ok value => return s!"got {value}"
  | .error e => return s!"failed: {e}"

#eval outcome (pure 4)                          -- "got 4"
#eval outcome (throw (IO.userError "no light")) -- "failed: no light"
```

Unlike pure tasks, actions that run at the same time can get in each other's way.
Two tasks that print, or that write to the same file, do so in an order that nobody chose.

## Is it done yet?

`get` and `IO.wait` block: the program stands still until the task has finished.
`IO.hasFinished` only asks.
It says whether a task has finished, and never waits.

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

Right after it is started, the task is still asleep, so the first answer is `false`.
After the wait, it has finished, and the second answer is `true`.

## Promises

Sometimes one task has to wait for something that happens in another one: a signal to start, or a word to pass on.
A **promise** is made for that.

A promise is a task whose result does not come from a computation.
Someone hands the result in later, by hand.

- `IO.Promise.new` creates a promise.
- `result!` is its task, which anyone can wait for.
- `resolve` supplies the value, and everyone who waits goes on.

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

Here is what happens, in order:

1. The promise `ready` is created, with no value yet.
2. The task `waiter` starts, and stops at once, because it waits for the promise.
3. The main program resolves the promise with `"go"`.
4. `waiter` wakes up, receives `"go"`, and finishes.
5. The main program collects the result of `waiter`.

`(α := String)` tells `IO.Promise.new` which type of value the promise will hold, because nothing else on that line says so.

~~~~exercism/caution
Every promise has to be resolved.
`result!` panics if the promise is thrown away without a value, and a task that waits for a promise that nobody resolves waits for ever.
~~~~
