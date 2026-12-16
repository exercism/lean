# Instructions

At the head of the stair to the inner vault sits a stone clerk, a cousin of the teller, with a slate for every visitor.
Nobody goes down without a pass: a name, an age, and a mark that names a person and a house, such as `sefa@saltmere`.
The clerk checks every field, and says what is wrong with the first one that fails.
A valid pass is stored as:

```lean
structure Pass where
  name : String
  age : Nat
  mark : String
  deriving Repr, BEq
```

## 1. Check the age

The Builders let nobody below the age of `13` into the vault, and the clerk does not believe in visitors older than `120`.

Define `validateAge`, a function that takes the text written in the age field.
It returns the age as a number, or an error:

- `"age must be a number"` if the text is not a number,
- `"age must be between 13 and 120"` if the number is outside that range.

```lean
#eval validateAge "15"  -- Except.ok 15
#eval validateAge "abc" -- Except.error "age must be a number"
#eval validateAge "9"   -- Except.error "age must be between 13 and 120"
```

## 2. Check the name

Define `validateName`, a function that takes the text written in the name field.
It returns the name without spaces around it, or an error:

- `"name must not be empty"` if nothing is left after removing the spaces,
- `"name must contain only letters and spaces"` otherwise, if the name contains anything else.

```lean
#eval validateName "  Sefa Orrin " -- Except.ok "Sefa Orrin"
#eval validateName "   "           -- Except.error "name must not be empty"
#eval validateName "T0bin"         -- Except.error "name must contain only letters and spaces"
```

## 3. Check the whole pass

A mark is valid if it contains an `@`.

Define `validatePass`, a function with three parameters:

1. the text of the name field,
2. the text of the age field,
3. the text of the mark field.

It returns the pass, or the first error, checking the name, then the age, then the mark.
An invalid mark gives the error `"mark must contain @"`.

```lean
#eval validatePass "Sefa" "36" "sefa@saltmere"
-- Except.ok { name := "Sefa", age := 36, mark := "sefa@saltmere" }
#eval validatePass "Sefa" "6" "sefa"           -- Except.error "age must be between 13 and 120"
```

## 4. Check the whole crew

The clerk takes the slates of a whole crew at once, and lets in all of them or none.

Define `validateAll`, a function that takes a list of slates, each a triple of the name, age and mark fields.
It returns the list of passes if every slate is valid, or the first error otherwise.

```lean
#eval validateAll [("Sefa", "36", "sefa@saltmere"), ("Tobin", "41", "tobin@saltmere")]
-- Except.ok [{ name := "Sefa", age := 36, mark := "sefa@saltmere" },
--  { name := "Tobin", age := 41, mark := "tobin@saltmere" }]
#eval validateAll [("Sefa", "36", "sefa@saltmere"), ("Tobin", "41", "tobin")]
-- Except.error "mark must contain @"
```
