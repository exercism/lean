# Instructions

Tobin brings you through the Glass Marsh in two days.
Where the causeway meets the outer wall of the Hollow Observatory stands a figure of green brass with three shelves in its chest: a peddler the Builders left behind, which still takes coins.
Sefa Orrin, a scholar of the Builders' script who has camped beside it for a month, shows you how it works, and asks to join you.

## 1. Name the ware

The peddler sells three wares, each with a code: `1` for rope, `2` for candles and `3` for chalk.

Define `wareName`, a function that takes a code.
It returns the name of the ware with that code, or `"unknown"` for any other code.

```lean
#eval wareName 2 -- "candles"
#eval wareName 7 -- "unknown"
```

## 2. Read the levers

The peddler has three levers, marked `A`, `B` and `C`, for shelves `1`, `2` and `3`.
Sefa's notes sometimes give a lever as a lowercase letter, which means the same shelf.
Any other character picks shelf `0`, which does not exist.

Define `shelfOf`, a function that takes the mark of a lever, a `Char`.
It returns the shelf that the lever picks.

```lean
#eval shelfOf 'B' -- 2
#eval shelfOf 'c' -- 3
#eval shelfOf '?' -- 0
```

## 3. Find the price

Prices depend on the shelf, and on whether the customer holds a Builders' token:

| shelf | price | price with a token |
| ----- | ----- | ------------------ |
| `1`   | `2`   | `2`                |
| `2`   | `3`   | `2`                |
| `3`   | `4`   | `3`                |

A shelf that does not exist costs `0`.

Define `price`, a function with two parameters: a shelf, and whether the customer holds a token.
It returns the price, in silver.

```lean
#eval price 2 false -- 3
#eval price 2 true  -- 2
#eval price 5 true  -- 0
```

## 4. Report the change

After a sale, a plate on the peddler's chest shows how many coins it gave back:

- `No change` for no coins,
- `1 coin returned` for one coin,
- for more coins, the number of coins followed by `coins returned`.

Define `changeMessage`, a function that takes the number of coins.
It returns the message on the plate.

```lean
#eval changeMessage 0 -- "No change"
#eval changeMessage 1 -- "1 coin returned"
#eval changeMessage 4 -- "4 coins returned"
```
