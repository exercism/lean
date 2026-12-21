# About

Lean has no `while` and no `for` in its basic language.
The functions of the last concepts ran once, from top to bottom.
So how does a program repeat anything: add up a list of any length, or multiply the numbers from `1` to `n`?

The answer is **recursion**: a function that calls itself.

If you come from a language with loops, this is the biggest change of habit in the whole track.
A loop says how to step through the work.
A recursive function says what the answer is, in terms of the answer to a smaller problem.

## Recursion on numbers

Take the factorial of `n`: the product of the numbers from `1` to `n`.
Two facts describe it completely.

- The factorial of `0` is `1`.
- The factorial of any other number is that number times the factorial of the number before it: `5! = 5 * 4!`.

A `Nat` is either `0`, or `k + 1` for some smaller `k`, and the function has one case for each.

```lean
def factorial (n : Nat) : Nat :=
  match n with
  | 0 => 1
  | k + 1 => (k + 1) * factorial k

#eval factorial 4 -- 24
```

Here is what happens for `factorial 4`.
Each call waits for the one below it.

| call          | becomes           | value |
| ------------- | ----------------- | ----- |
| `factorial 4` | `4 * factorial 3` | `24`  |
| `factorial 3` | `3 * factorial 2` | `6`   |
| `factorial 2` | `2 * factorial 1` | `2`   |
| `factorial 1` | `1 * factorial 0` | `1`   |
| `factorial 0` | `1`               | `1`   |

The calls go down the first two columns until `factorial 0` answers without calling anything.
Then the values come back up the last column: `1`, `1`, `2`, `6`, `24`.

Every recursive function has these two parts.

- A **base case** gives an answer directly: here it is the case for `0`.
- A **recursive case** calls the function on a smaller value, and builds its answer from the result.

Because every call is on a smaller number, the calls always reach the base case.

## Trust the recursive call

Tracing every call, as the table does, is a good way to see that recursion works, and a poor way to write it.
To write a recursive function, do not follow the calls down.
Assume that the recursive call already gives the right answer for the smaller value, and ask one question: given that answer, what is left to do?

For `factorial (k + 1)`, assume that `factorial k` is right.
What is left is one multiplication.

## Recursion on lists

A list is either `[]`, or `x :: rest` for some shorter list `rest`.
This gives recursive functions on lists the same shape: a base case for the empty list, and a recursive case that deals with `x` and leaves `rest` to the recursive call.

```lean
def countEven (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: rest =>
    if x % 2 == 0 then 1 + countEven rest else countEven rest

#eval countEven [1, 2, 3, 4, 6] -- 3
```

Trust the recursive call: `countEven rest` is the number of even values in the rest of the list.
The only question is what the first value adds to it: one more, or nothing.

The base case answers for the list with nothing in it.
An empty list has no even values, so the answer is `0`.

A recursive function can also build a list.

```lean
def doubleAll (xs : List Nat) : List Nat :=
  match xs with
  | [] => []
  | x :: rest => (x * 2) :: doubleAll rest

#eval doubleAll [1, 2, 3] -- [2, 4, 6]
```

Assume that `doubleAll rest` is the rest of the list, doubled.
What is left is to double `x` and to put it in front.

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

A loop that never ends is a familiar bug.
Its recursive twin is a function that calls itself forever.

Lean does not allow it.
Every Lean function must return a result, so Lean checks that a recursive function cannot call itself forever.
For the functions above, this is easy to see: each recursive call is on a smaller part of the argument, `k` instead of `k + 1`, or `rest` instead of `x :: rest`.
This is called **structural recursion**, and Lean accepts it without any help.

A function that calls itself on the same or a bigger value is rejected, with an error that says Lean failed to prove termination.

```lean
-- error: fail to show termination
def forever (n : Nat) : Nat :=
  forever (n + 1)
```

So when you write a recursive function, match on the argument, and call the function on the pieces that the pattern gives you.

## The library is written this way

Many functions that you have used, such as `List.length` or `List.contains`, are defined with recursion in exactly this way.
Here is a `length` of our own.

```lean
def len (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | _ :: rest => 1 + len rest

#eval len [7, 8, 9] -- 3
```

## Choosing the base case

A base case is easy to get wrong, because it often looks like a question with no answer.
What is the product of no numbers?
The base case is the value that makes the recursive case right.
`factorial 1` is `1 * factorial 0`, and it should be `1`, so `factorial 0` has to be `1`.
For a sum, the same reasoning gives `0`; for "do all values pass?", it gives `true`; for "does any value pass?", `false`.

## The cost of two recursive calls

`fib` calls itself twice, and each of those calls does so again.
`fib 30` makes more than a million calls, most of them for numbers that were already computed.
Carrying two numbers along avoids the repeated work.

```lean
def fibFast (n : Nat) : Nat :=
  go n 0 1
where
  go (steps current next : Nat) : Nat :=
    match steps with
    | 0 => current
    | k + 1 => go k next (current + next)

#eval fibFast 90 -- 2880067194370816120
```

The concept on tail recursion explains this style.

## Recursion that is not structural

Some functions call themselves on a value that is smaller, but not a piece of the argument: `n / 2` instead of `k`.
Lean accepts those too, but may need help to see that the value gets smaller.
The concept on termination shows how.
