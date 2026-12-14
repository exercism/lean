# Hints

## General

- [Headers and Signatures][headers] in the Lean reference covers default and named arguments.

## 1. Price a drink

- A default value is written after the parameter's type: `(shots : Nat := 2)`.
- An `if` expression can add the price of the milk.

## 2. Price an order

- You can call `drinkPrice` from `orderPrice`.

## 3. Apply a discount

- The discount is the price times the percentage, divided by `100`.

## 4. Price the office order

- Named arguments let you set `milk` without repeating the number of shots.
- Named arguments let you call `withDiscount` with a different percentage.

[headers]: https://lean-lang.org/doc/reference/latest/Definitions/Headers-and-Signatures/
