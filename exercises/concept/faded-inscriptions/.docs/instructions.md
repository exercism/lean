# Instructions

Every shelf of the archive has a label, and every chest on it bears an inscription in the Builders' script.
Sefa reads them out one after another, and you write down what she makes of each.
Some inscriptions are clear, some are so faded that she adds a word of doubt, and some are lost for good.

The exercise file already defines two types:

```lean
structure Shelf (α : Type) where
  label : String
  items : List α
  deriving Repr, BEq

inductive Reading (α : Type) where
  | clear (value : α)
  | faded (value : α) (doubt : String)
  | lost
  deriving Repr, BEq
```

A `Shelf α` has a label and a list of items of type `α`.
A `Reading α` is what Sefa makes of one inscription: a clear value, a faded value with her doubt about it, or nothing.

The examples below use this shelf:

```lean
def lenses : Shelf (Reading String) :=
  { label := "IV", items := [.clear "burning glass", .faded "moon lens" "or noon lens", .lost] }
```

## 1. Map over a shelf

Complete the `Functor` instance for `Shelf`.
`map` applies the function to every item, and keeps the label.

```lean
#eval (· + 1) <$> ({ label := "II", items := [1, 2, 3] } : Shelf Nat)
-- { label := "II", items := [2, 3, 4] }
#eval String.length <$> ({ label := "III", items := ["oil", "wick"] } : Shelf String)
-- { label := "III", items := [3, 4] }
```

## 2. Map over a reading

Complete the `Functor` instance for `Reading`.
`map` applies the function to the value of a reading, and keeps the doubt of a faded one.
A lost reading stays lost.

```lean
#eval (· * 2) <$> Reading.faded 21 "or 27"     -- FadedInscriptions.Reading.faded 42 "or 27"
#eval (· * 2) <$> (Reading.lost : Reading Nat) -- FadedInscriptions.Reading.lost
```

## 3. Make a fair copy

Sefa's readings are noted down in a hurry.
The fair copy of a text starts with a capital letter, and ends with a full stop.

Define `fairCopy`, a function that takes texts in any functor.
It returns the fair copy of every text.

```lean
#eval fairCopy ["burning glass", "moon lens"] -- ["Burning glass.", "Moon lens."]
#eval fairCopy (Reading.clear "moon lens")    -- FadedInscriptions.Reading.clear "Moon lens."
```

## 4. Mark the items

Once an item leaves its shelf, nobody knows where it belongs.
Define `withShelfMark`, a function that takes a shelf.
It returns the shelf with every item turned into a pair: the label of the shelf, and the item.

```lean
#eval withShelfMark ({ label := "II", items := [7, 9] } : Shelf Nat)
-- { label := "II", items := [("II", 7), ("II", 9)] }
#eval withShelfMark ({ label := "V", items := [] } : Shelf Nat)
-- { label := "V", items := [] }
```

## 5. Count the runes

The Builders wrote one rune for each character.
Define `runeCounts`, a function that takes a shelf of readings of texts.
It returns the shelf with every text replaced by its number of runes.

```lean
#eval runeCounts lenses
-- { label := "IV",
--   items := [FadedInscriptions.Reading.clear 13,
--             FadedInscriptions.Reading.faded 9 "or noon lens",
--             FadedInscriptions.Reading.lost] }
#eval runeCounts { label := "V", items := [] }
-- { label := "V", items := [] }
```
