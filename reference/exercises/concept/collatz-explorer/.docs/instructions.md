# Instructions

Your school's math club spends its Friday afternoons on puzzles about whole numbers, and you are writing the program the club uses to check its answers.
Each function in the program calls itself on a smaller number, until it reaches an answer.
The last one is the club's favorite puzzle: there, nobody knows whether the numbers ever get small.

## 1. Add the digits

Define `digitSum`, a function that takes a number.
It returns the sum of its decimal digits.

```lean
#eval digitSum 2026 -- 10
#eval digitSum 7    -- 7
```

## 2. Write a number in binary

Define `toBinary`, a function that takes a number.
It returns the binary digits of the number, starting with the leftmost digit, as a list of `0`s and `1`s.
The binary digits of `0` are `[0]`.

```lean
#eval toBinary 6 -- [1, 1, 0]
#eval toBinary 0 -- [0]
```

## 3. Find the greatest common divisor

The greatest common divisor of two numbers is the largest number that divides both.
Euclid found a way to compute it more than two thousand years ago:

- the greatest common divisor of `a` and `0` is `a`,
- otherwise, the greatest common divisor of `a` and `b` is the greatest common divisor of `b` and `a % b`.

Define `gcd`, a function that takes two numbers, `a` and `b`.
It returns their greatest common divisor, using Euclid's method.

```lean
#eval gcd 48 18 -- 6
#eval gcd 7 0   -- 7
```

## 4. Find the highest point of a Collatz sequence

The Collatz sequence of a number starts with that number.
Then, as long as the number is not `1`:

- an even number is halved,
- an odd number is multiplied by `3`, and `1` is added.

Every number anyone has tried eventually reaches `1`, but nobody has been able to prove that this always happens.
On the way, the numbers can climb very high: the sequence of `6` is `6, 3, 10, 5, 16, 8, 4, 2, 1`.

Define `collatzPeak`, a function that takes a number of at least `1`.
It returns the largest number in its sequence.

```lean
#eval collatzPeak 1  -- 1
#eval collatzPeak 6  -- 16
#eval collatzPeak 27 -- 9232
```
