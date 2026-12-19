# Instructions

Beyond the river stands the pass gate, where a clerk seals the papers of everyone who travels inland.
She remembers Ilva, and shows you the copy of her pass: a number, a name and a trade, on a single line.
You cannot follow without a pass of your own, drawn up in exactly the same way.

## 1. Format the name

A pass shows the first name with a capital first letter, and the family name in capitals.
The rest of the first name is left as it was written.

Define `displayName`, a function that takes a first name and a family name.
It returns the name as it is shown on a pass.

```lean
#eval displayName "ilva" "quill" -- "Ilva QUILL"
#eval displayName "Tobin" "Reed" -- "Tobin REED"
```

## 2. Format the trade

Trades are shown in capitals.
Travelers without a trade leave the field empty, and are shown as `TRAVELER`.

Define `tradeLabel`, a function that takes a trade.
It returns the trade as it is shown on a pass.

```lean
#eval tradeLabel "scholar" -- "SCHOLAR"
#eval tradeLabel ""        -- "TRAVELER"
```

## 3. Build the pass line

A pass line has the pass number after a `#`, then the name, then ` - `, then the trade.

Define `passLine`, a function with four parameters: the first name, the family name, the trade, and the pass number.
It returns the full pass line.

```lean
#eval passLine "ilva" "quill" "scholar" 42 -- "#42 Ilva QUILL - SCHOLAR"
#eval passLine "tobin" "reed" "" 7         -- "#7 Tobin REED - TRAVELER"
```

## 4. Check the length

The clerk's seal leaves room for at most `30` characters on the line.

Define `fitsOnSeal`, a function with the same four parameters as `passLine`.
It returns `true` when the pass line fits.

```lean
#eval fitsOnSeal "ilva" "quill" "scholar" 42                -- true
#eval fitsOnSeal "bartholomew" "underhill" "navigator" 1234 -- false
```
