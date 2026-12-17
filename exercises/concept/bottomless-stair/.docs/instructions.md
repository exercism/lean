# Instructions

The second lead, the well, is a round shaft with a gate of brass dials at its rim.
The gate asks three riddles about numbers before it lets anyone onto the stair below, and Sefa reads them out from the Builders' script.
The stair is the strangest thing in the mines: nobody has ever proved that it has a bottom.

## 1. Add the digits

The first dial shows a number, and wants the sum of its digits.

Define `digitSum`, a function that takes a number.
It returns the sum of its decimal digits.

```lean
#eval digitSum 2026 -- 10
#eval digitSum 7    -- 7
```

## 2. Write a number in binary

The second dial wants its number the way the Builders' machines count, in binary.

Define `toBinary`, a function that takes a number.
It returns the binary digits of the number, starting with the leftmost digit, as a list of `0`s and `1`s.
The binary digits of `0` are `[0]`.

```lean
#eval toBinary 6 -- [1, 1, 0]
#eval toBinary 0 -- [0]
```

## 3. Find the greatest common divisor

The third dial shows two numbers, and wants the largest number that divides both: their greatest common divisor.
The rule for finding it is carved under the dial:

- the greatest common divisor of `a` and `0` is `a`,
- otherwise, the greatest common divisor of `a` and `b` is the greatest common divisor of `b` and `a % b`.

Define `gcd`, a function that takes two numbers, `a` and `b`.
It returns their greatest common divisor, found by the rule of the gate.

```lean
#eval gcd 48 18 -- 6
#eval gcd 7 0   -- 7
```

## 4. Find the highest landing

Behind the gate, a stair runs along the wall of the well, from one numbered landing to the next.
It does not simply go down:

- from a landing with an even number, it leads to the landing with half that number,
- from a landing with an odd number, it leads to the landing with three times that number, plus `1`.

Landing `1` is the floor of the well.
From every landing that anyone has tried, the stair reaches the floor in the end, but nobody has been able to prove that it does so from all of them.
On the way, it can climb very high: from landing `6`, it passes the landings `3, 10, 5, 16, 8, 4, 2` and then reaches `1`.

Define `highestLanding`, a function that takes the number of a landing, which is at least `1`.
It returns the highest number among the landings on the way from there to the floor, counting the landing where you start.

```lean
#eval highestLanding 1  -- 1
#eval highestLanding 6  -- 16
#eval highestLanding 27 -- 9232
```
