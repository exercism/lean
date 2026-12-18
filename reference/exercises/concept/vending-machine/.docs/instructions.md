# Instructions

You are writing the software for a vending machine.
The machine has three rows of snacks, and a keypad where customers type a letter to pick a row.

## 1. Name the snack

Each snack has a code: `1` for chips, `2` for cookies and `3` for pretzels.

Define `snackName`, a function that takes a code.
It returns the name of the snack with that code, or `"unknown"` for any other code.

```lean
#eval snackName 2 -- "cookies"
#eval snackName 7 -- "unknown"
```

## 2. Read the keypad

The keypad has the letters `A`, `B` and `C`, for rows `1`, `2` and `3`.
Customers sometimes type the lowercase letter, which picks the same row.
Any other key picks row `0`, which does not exist.

Define `rowOf`, a function that takes the key that was pressed, a `Char`.
It returns the row that the key picks.

```lean
#eval rowOf 'B' -- 2
#eval rowOf 'c' -- 3
#eval rowOf '?' -- 0
```

## 3. Find the price

Prices depend on the row, and on whether the customer has a member card:

| row | price | price for members |
| --- | ----- | ----------------- |
| `1` | `2`   | `2`               |
| `2` | `3`   | `2`               |
| `3` | `4`   | `3`               |

A row that does not exist costs `0`.

Define `price`, a function with two parameters: a row, and whether the customer is a member.
It returns the price, in dollars.

```lean
#eval price 2 false -- 3
#eval price 2 true  -- 2
#eval price 5 true  -- 0
```

## 4. Report the change

After a sale, the machine shows how many coins it returned:

- `No change` for no coins,
- `1 coin returned` for one coin,
- for more coins, the number of coins followed by `coins returned`.

Define `changeMessage`, a function that takes the number of coins.
It returns the message the machine shows.

```lean
#eval changeMessage 0 -- "No change"
#eval changeMessage 1 -- "1 coin returned"
#eval changeMessage 4 -- "4 coins returned"
```
