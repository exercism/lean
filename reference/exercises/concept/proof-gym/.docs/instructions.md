# Instructions

You are writing the delivery app of a small bakery, which packs its cookies in boxes of six.
Your teammates check the app with tests.
You will check a few facts with theorems instead: Lean checks every theorem each time the app is compiled, so a theorem cannot be skipped or forgotten.

These definitions are given in the file you start with:

```lean
def boxesFor (cookies : Nat) : Nat := (cookies + 5) / 6

def isHeavy (boxes : Nat) : Bool := boxes > 4

def standardOrders : List Nat := [6, 12, 18, 24]
```

`boxesFor` returns the number of boxes an order needs, and `isHeavy` tells the driver to use the van instead of the bike.

In tasks 1 to 5, the exercise file states a theorem, and you replace its `sorry` with a proof.
The program only compiles if every proof is correct.

## 1. A dozen cookies

Prove `dozen_boxes : boxesFor 12 = 2`.

## 2. Ten boxes go by van

Prove `ten_heavy : isHeavy 10 = true`.

## 3. A partial box counts

Prove `round_up : boxesFor 7 = 2 ∧ boxesFor 6 = 1`.
Write the proof as a pair, `⟨_, _⟩`.

## 4. Two boxes or three

A teammate is not sure whether thirteen cookies need two boxes or three.

Prove `thirteen_cookies : boxesFor 13 = 2 ∨ boxesFor 13 = 3`.
Write the proof with `Or.inl` or `Or.inr`.

## 5. Standard orders go by bike

Prove `standard_by_bike : ∀ n ∈ standardOrders, isHeavy (boxesFor n) = false`.

## 6. Check an order list

Define `allByBike`, a function that takes a list of orders, each one a number of cookies.
It returns whether every order can go by bike, by deciding the proposition `∀ n ∈ orders, isHeavy (boxesFor n) = false`.

```lean
#eval allByBike [6, 12, 24] -- true
#eval allByBike [6, 30]     -- false
```
