# Instructions

Welcome to the proof gym, where you train your proving muscles on a few small functions.
These are given in the file you start with:

```lean
def double (n : Nat) : Nat := n + n

def isSmall (n : Nat) : Bool := n < 10

def squares : List Nat := [0, 1, 4, 9, 16]
```

In tasks 1 to 5, the exercise file states a theorem, and you replace its `sorry` with a proof.
The program only compiles if every proof is correct.

## 1. Double three

Prove `double_three : double 3 = 6`.

## 2. Three is small

Prove `small_three : isSmall 3 = true`.

## 3. Two facts at once

Prove `double_and_small : double 2 = 4 ∧ isSmall 4 = true`.

## 4. One of two

Prove `double_one : double 1 = 3 ∨ double 1 = 2`.

## 5. All squares are below twenty

Prove `squares_below : ∀ x ∈ squares, x < 20`.

## 6. Check a list

Define `allSmall`, a function that takes a list of numbers.
It returns whether every number in the list is less than `10`, by deciding that proposition.

```lean
#eval allSmall [1, 2, 3] -- true
#eval allSmall [1, 20]   -- false
```
