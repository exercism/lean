# Introduction

A recursive function is a function that calls itself.
Lean has no loops in its basic language: recursion is how you repeat work.

## Recursion on numbers

A `Nat` is either `0`, or `n + 1` for some smaller `n`.
A recursive function handles both cases.

```lean
def factorial (n : Nat) : Nat :=
  match n with
  | 0 => 1
  | k + 1 => (k + 1) * factorial k

#eval factorial 5 -- 120
```

The case without a recursive call, here `0`, is called the base case.
Every other case calls the function on a smaller number, so the calls always reach the base case.

## Recursion on lists

A list is either `[]`, or `x :: rest` for some shorter list `rest`.
This gives recursive functions on lists the same shape.

```lean
def countEven (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: rest =>
    if x % 2 == 0 then 1 + countEven rest else countEven rest

#eval countEven [1, 2, 3, 4, 6] -- 3
```

To understand a recursive function, it helps to trust the recursive call.
Assume that `countEven rest` already gives the right answer for the rest of the list.
Then the only question is what to do with the first value.

A recursive function can also build a list.

```lean
def doubleAll (xs : List Nat) : List Nat :=
  match xs with
  | [] => []
  | x :: rest => (x * 2) :: doubleAll rest

#eval doubleAll [1, 2, 3] -- [2, 4, 6]
```

## More cases, more calls

A function can have several base cases, and it can call itself more than once.
In the Fibonacci sequence, each number is the sum of the two before it.

```lean
def fib (n : Nat) : Nat :=
  match n with
  | 0 => 0
  | 1 => 1
  | k + 2 => fib k + fib (k + 1)

#eval fib 10 -- 55
```

The pattern `k + 2` matches the numbers from `2` on, and both calls are on smaller numbers.

## Recursion on two values

A function can also go down two values at once, with a `match` on both.
This one pairs up the values of two lists, and stops when either list ends.

```lean
def pairUp (xs ys : List Nat) : List (Nat × Nat) :=
  match xs, ys with
  | x :: xs, y :: ys => (x, y) :: pairUp xs ys
  | _, _ => []

#eval pairUp [1, 2, 3] [10, 20] -- [(1, 10), (2, 20)]
```

## Lean checks that recursion ends

Every Lean function must return a result, so Lean checks that a recursive function cannot call itself forever.
For the functions above, this is easy to see: each recursive call is on a smaller part of the argument, `k` instead of `k + 1`, or `rest` instead of `x :: rest`.
This is called structural recursion, and Lean accepts it without any help.

A function that calls itself on the same or a bigger value is rejected, with an error that says Lean failed to prove termination.

```lean
-- error: fail to show termination
def forever (n : Nat) : Nat :=
  forever (n + 1)
```

Many functions you have used, like `List.length` or `List.contains`, are defined with recursion in exactly this way.
