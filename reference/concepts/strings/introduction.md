# Introduction

A `String` is a piece of text.
A string literal is written between double quotes.

```lean
def greeting : String := "Hello, Lean!"
```

Inside a string, some characters are written with a backslash, as in character literals:

- `\n` is a new line,
- `\t` is a tab,
- `\"` is a double quote,
- `\\` is a backslash.

```lean
def quote : String := "She said \"hi\"."
```

## Joining strings

`++` joins two strings together.
`String.append` does the same, as a function.

```lean
#eval "Hello, " ++ "world"            -- "Hello, world"
#eval String.append "Hello, " "world" -- "Hello, world"
```

`push` adds one character at the end of a string.

```lean
#eval "Hello".push '!' -- "Hello!"
```

## Asking questions about a string

As with characters, a function whose name starts with `String.` can be called with a dot after a string.
`s.length` means the same as `String.length s`.

```lean
#eval "Lean".length          -- 4
#eval "".isEmpty             -- true
#eval "Lean".startsWith "Le" -- true
#eval "Lean".endsWith "an"   -- true
#eval "Lean".contains 'e'    -- true
```

`length` counts characters, so `"naïve".length` is `5`.

Strings can be compared with `==`, `!=`, `<`, `<=`, `>` and `>=`.
`<` compares strings character by character, like a dictionary, so uppercase letters come before lowercase ones.

```lean
#eval "apple" == "apple" -- true
#eval "apple" < "banana" -- true
#eval "Zoo" < "apple"    -- true
```

## Changing case

```lean
#eval "Lean".toUpper      -- "LEAN"
#eval "Lean".toLower      -- "lean"
#eval "lean".capitalize   -- "Lean"
```

`capitalize` only changes the first character.
Like the `Char` functions, these only change the letters `a` to `z` and `A` to `Z`.

## Numbers as strings

`toString` turns a number into a string.

```lean
#eval toString 42 ++ " apples" -- "42 apples"
```

## String interpolation

String interpolation builds a string from pieces.
Write `s!` before the opening quote, and put any expression between `{` and `}`.
Each expression is turned into a string with `toString`.

```lean
def apples : Nat := 3

#eval s!"I have {apples} apples."           -- "I have 3 apples."
#eval s!"Twice as many is {apples * 2}."    -- "Twice as many is 6."
```
