# Instructions

You are building the sign-up form of a website for a chess club.
Every field must be checked, and the user must be told what is wrong.
A valid form is stored as:

```lean
structure Form where
  name : String
  age : Nat
  email : String
  deriving Repr, BEq
```

## 1. Check the age

Define `validateAge`, a function that takes the text typed in the age field.
It returns the age as a number, or an error:

- `"age must be a number"` if the text is not a number,
- `"age must be between 13 and 120"` if the number is outside that range.

```lean
#eval validateAge "15"  -- Except.ok 15
#eval validateAge "abc" -- Except.error "age must be a number"
#eval validateAge "9"   -- Except.error "age must be between 13 and 120"
```

## 2. Check the name

Define `validateName`, a function that takes the text typed in the name field.
It returns the name without spaces around it, or an error:

- `"name must not be empty"` if nothing is left after removing the spaces,
- `"name must contain only letters and spaces"` otherwise, if the name contains anything else.

```lean
#eval validateName "  Ada Lovelace " -- Except.ok "Ada Lovelace"
#eval validateName "   "             -- Except.error "name must not be empty"
#eval validateName "R2D2"            -- Except.error "name must contain only letters and spaces"
```

## 3. Check the whole form

An email is valid if it contains an `@`.

Define `validateForm`, a function with three parameters:

1. the text of the name field,
2. the text of the age field,
3. the text of the email field.

It returns the form, or the first error, checking the name, then the age, then the email.
An invalid email gives the error `"email must contain @"`.

```lean
#eval validateForm "Ada" "36" "ada@example.com"
-- Except.ok { name := "Ada", age := 36, email := "ada@example.com" }
#eval validateForm "Ada" "6" "ada"              -- Except.error "age must be between 13 and 120"
```

## 4. Check many forms

The club also signs up whole school teams at once.

Define `validateAll`, a function that takes a list of forms, each a triple of the name, age and email fields.
It returns the list of checked forms if every form is valid, or the first error otherwise.

```lean
#eval validateAll [("Ada", "36", "ada@example.com"), ("Alan", "41", "alan@example.com")]
-- Except.ok [{ name := "Ada", age := 36, email := "ada@example.com" },
--  { name := "Alan", age := 41, email := "alan@example.com" }]
#eval validateAll [("Ada", "36", "ada@example.com"), ("Alan", "41", "alan")]
-- Except.error "email must contain @"
```
