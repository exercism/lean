# Introduction

## Accumulators

The recursive functions you have written so far do some work after the recursive call returns.

```lean
def sum (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: rest => x + sum rest
```

To compute `sum [1, 2, 3]`, Lean computes `1 + (2 + (3 + 0))`.
Each `+` has to wait until the recursive call below it is done.

Another way is to carry the result along as you go, in an extra parameter called an accumulator.

```lean
def sumFrom (acc : Nat) (xs : List Nat) : Nat :=
  match xs with
  | [] => acc
  | x :: rest => sumFrom (acc + x) rest

#eval sumFrom 0 [1, 2, 3] -- 6
```

Now the additions happen on the way down: `sumFrom 0 [1, 2, 3]` calls `sumFrom 1 [2, 3]`, which calls `sumFrom 3 [3]`, which calls `sumFrom 6 []`, which returns `6`.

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

A helper can have several accumulators.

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

## Tail calls

In `go`, the recursive call is the very last thing the function does.
This is called a tail call, and a function whose recursive calls are all tail calls is tail recursive.

In compiled code, Lean turns tail calls into a loop.
A tail recursive function can therefore work through a list with millions of values, while a function that waits for its recursive call might run out of memory for its call stack.

## Building lists with an accumulator

When an accumulator builds a list with `::`, the values come out in reverse order, because the first value is added first, at the back.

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
