# About

The recursive functions that you have written so far do some work after the recursive call returns.

```lean
def sum (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: rest => x + sum rest
```

To compute `sum [1, 2, 3]`, Lean computes `1 + (2 + (3 + 0))`.
Each `+` has to wait until the recursive call below it is done, and Lean has to remember every waiting `+`.

| step | expression                   |
| ---- | ---------------------------- |
| 1    | `sum [1, 2, 3]`              |
| 2    | `1 + sum [2, 3]`             |
| 3    | `1 + (2 + sum [3])`          |
| 4    | `1 + (2 + (3 + sum []))`     |
| 5    | `1 + (2 + (3 + 0))`          |
| 6    | `6`                          |

The expression grows with the list.
For a list of a million values, a million additions are waiting at step 5, and a program can run out of memory for them.

## Accumulators

Another way is to carry the result along as you go, in an extra parameter called an **accumulator**.

```lean
def sumFrom (acc : Nat) (xs : List Nat) : Nat :=
  match xs with
  | [] => acc
  | x :: rest => sumFrom (acc + x) rest

#eval sumFrom 0 [1, 2, 3] -- 6
```

Now the additions happen on the way down, and nothing waits.

| step | expression            |
| ---- | --------------------- |
| 1    | `sumFrom 0 [1, 2, 3]` |
| 2    | `sumFrom 1 [2, 3]`    |
| 3    | `sumFrom 3 [3]`       |
| 4    | `sumFrom 6 []`        |
| 5    | `6`                   |

The expression stays the same size at every step.

If you know loops, this will look familiar.
The accumulator is the variable that a loop updates, each call is one turn of the loop, and the base case returns the variable when the list has run out.
The difference is that nothing is updated: each call gets a new value for `acc`.

Two things change in the function, compared with `sum`.

- The base case returns the accumulator, and not a fixed value.
- The recursive case does its work in the argument, `acc + x`, before the call.

## A helper with `where`

The caller should not have to pass the starting value of the accumulator.
The usual way to hide it is a helper function, often called `go`, defined with `where`.

```lean
def total (xs : List Nat) : Nat :=
  go 0 xs
where
  go (acc : Nat) (xs : List Nat) : Nat :=
    match xs with
    | [] => acc
    | x :: rest => go (acc + x) rest

#eval total [1, 2, 3] -- 6
```

The main function has one line: it starts the helper with the first value of the accumulator.

A helper can have several accumulators, as a loop can have several variables.

```lean
def average (xs : List Nat) : Nat :=
  go 0 0 xs
where
  go (sum count : Nat) (xs : List Nat) : Nat :=
    match xs with
    | [] => if count == 0 then 0 else sum / count
    | x :: rest => go (sum + x) (count + 1) rest

#eval average [2, 4, 9] -- 5
```

A helper can also stop early: a case that returns a value without a recursive call ends the whole computation there, like a `return` inside a loop.

```lean
def firstAbove (limit : Nat) (xs : List Nat) : Option Nat :=
  go 0 xs
where
  go (position : Nat) (xs : List Nat) : Option Nat :=
    match xs with
    | [] => none
    | x :: rest => if x > limit then some position else go (position + 1) rest

#eval firstAbove 10 [3, 8, 12, 40] -- some 2
#eval firstAbove 99 [3, 8, 12, 40] -- none
```

## Tail calls

In `go`, the recursive call is the very last thing that the function does: its result is returned as it is.
This is called a **tail call**, and a function whose recursive calls are all tail calls is **tail recursive**.

`x + sum rest` is not a tail call, because the `+` still has to happen after `sum rest` returns.

In compiled code, Lean turns tail calls into a loop.
A tail recursive function can therefore work through a list with millions of values in a fixed amount of memory.

## Building lists with an accumulator

When an accumulator builds a list with `::`, the values come out in reverse order, because the first value is added first, and ends up at the back.

```lean
def evens (xs : List Nat) : List Nat :=
  go [] xs
where
  go (acc xs : List Nat) : List Nat :=
    match xs with
    | [] => acc.reverse
    | x :: rest => if x % 2 == 0 then go (x :: acc) rest else go acc rest

#eval evens [1, 2, 3, 4] -- [2, 4]
```

This is why such functions often call `reverse` at the end.
Adding at the back with `acc ++ [x]` would keep the order, but it walks the whole accumulator at every step, which makes the function slow on long lists.

## A helper with `let rec`

`let rec` defines the helper inside the function instead, before the line that uses it.
A plain `let` would not do: without `rec`, a local function cannot call itself.

```lean
def product (xs : List Nat) : Nat :=
  let rec go (acc : Nat) (xs : List Nat) : Nat :=
    match xs with
    | [] => acc
    | x :: rest => go (acc * x) rest
  go 1 xs

#eval product [2, 3, 4] -- 24
```

`where` puts the main line of the function first, and `let rec` keeps the helper next to its use: which one to write is a matter of taste.

## When does it matter?

Tail recursion is about memory, and about nothing else: both versions of `sum` give the same result.
For short lists, the plain version is fine, and often easier to read.
Reach for an accumulator when the input can be long, or when the accumulator makes the function clearer, as in `average`.

## Not every function has a tail recursive form of the same shape

A function that makes two recursive calls, such as one that walks a tree, cannot make both of them tail calls.
The second call can be a tail call, and the first one still has to wait.
