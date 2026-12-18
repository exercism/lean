# Instructions

Beyond the rockfall, a side passage ends in a camp: bedrolls, cold ashes, and a banner with a gilded compass.
Captain Varro of the Gilded Compass, Ilva's oldest rival, was here with a crew before you.
They left in a hurry, because the captain's log still lies open on a crate, beside a rubbing of some bronze plate that is covered in Builders' numerals.
Each entry of the log starts with a kind, then a colon, then a note:

```text
LOSS: candles spoiled 28
```

Every entry has at least one colon, but Varro writes fast: there may be extra spaces, and the kinds may be written in any case.

## 1. Read the kind

Define `kind`, a function that takes an entry.
It returns the text before the first colon, without spaces around it, in upper case.

```lean
#eval kind "LOSS: candles spoiled 28" -- "LOSS"
#eval kind "  danger : loose rock"    -- "DANGER"
```

## 2. Read the note

Define `note`, a function that takes an entry.
It returns the text after the first colon, without spaces around it.
The note itself may contain colons.

```lean
#eval note "LOSS: candles spoiled 28" -- "candles spoiled 28"
#eval note "camp:  set out at 12:30 " -- "set out at 12:30"
```

## 3. Read the amount

Some notes end with an amount: a number, after a space.

Define `amount`, a function that takes an entry.
It returns the amount of the entry's note, or `none` if the note does not end with a number.

```lean
#eval amount "LOSS: candles spoiled 28" -- some 28
#eval amount "CAMP: all quiet"          -- none
```

## 4. Tidy the entry

Sefa wants a copy of the log in your journal, in a tidier form: the note comes first, followed by the kind in lower case between parentheses.

Define `reformat`, a function that takes an entry.
It returns the entry in the tidy form.

```lean
#eval reformat "LOSS: candles spoiled 28" -- "candles spoiled 28 (loss)"
#eval reformat " Danger :loose rock  "    -- "loose rock (danger)"
```

## 5. Hide the numbers

A journal can be lost or taken, and the depths, hours and counts in the log are worth more than the rest of it.
In the copy, every digit is replaced by `#`.

Define `hideNumbers`, a function that takes an entry.
It returns the entry with every digit replaced by `#`.

```lean
#eval hideNumbers "LOSS: candles spoiled 28" -- "LOSS: candles spoiled ##"
#eval hideNumbers "CAMP: all quiet"          -- "CAMP: all quiet"
```
