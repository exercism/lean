# Introduction

A `Char` is a single character, such as a letter, a digit, a space or a punctuation mark.
A character literal is written between single quotes.

```lean
def initial : Char := 'L'
def digit : Char := '7'
def space : Char := ' '
```

Some characters are written with a backslash:

- `'\n'` is a new line,
- `'\t'` is a tab,
- `'\''` is a single quote,
- `'\\'` is a backslash.

## Comparing characters

Characters can be compared with `==`, `!=`, `<`, `<=`, `>` and `>=`.
Letters are ordered alphabetically, but every uppercase letter comes before every lowercase letter.

```lean
#eval 'a' == 'a' -- true
#eval 'a' < 'b'  -- true
#eval 'Z' < 'a'  -- true
```

## Asking questions about a character

Lean has functions that check what kind of character you have.
Each of them returns a `Bool`.

| function            | `true` when the character is…             | example                         |
| ------------------- | ----------------------------------------- | ------------------------------- |
| `Char.isAlpha`      | a letter from `a` to `z` or `A` to `Z`    | `Char.isAlpha 'q' -- true`      |
| `Char.isDigit`      | a digit from `0` to `9`                   | `Char.isDigit '4' -- true`      |
| `Char.isAlphanum`   | a letter or a digit                       | `Char.isAlphanum '!' -- false`  |
| `Char.isUpper`      | a letter from `A` to `Z`                  | `Char.isUpper 'Q' -- true`      |
| `Char.isLower`      | a letter from `a` to `z`                  | `Char.isLower 'Q' -- false`     |
| `Char.isWhitespace` | a space, a tab or a line-ending character | `Char.isWhitespace ' ' -- true` |

These functions only know the letters `a` to `z` and `A` to `Z`: `'É'.isUpper` is `false`.

When a function's name starts with the name of a value's type, you can also call it with a dot after the value.
`c.isDigit` means the same as `Char.isDigit c`.

```lean
def isCodeSymbol (c : Char) : Bool :=
  c.isDigit || c == '#'

#eval isCodeSymbol '5' -- true
#eval isCodeSymbol '#' -- true
#eval isCodeSymbol 'x' -- false
```

## Changing case

`toUpper` and `toLower` change the case of a letter from `a` to `z` or `A` to `Z`.
Any other character is returned unchanged, including letters with accents such as `'é'`.

```lean
#eval 'g'.toUpper -- 'G'
#eval 'G'.toLower -- 'g'
#eval '?'.toUpper -- '?'
```

## Characters and numbers

Every character has a number, called its code point.
`toNat` gives the code point of a character, and `Char.ofNat` gives the character with a code point.

```lean
#eval 'a'.toNat     -- 97
#eval 'b'.toNat     -- 98
#eval Char.ofNat 99 -- 'c'
```

The letters from `'a'` to `'z'` have consecutive code points, and so do the letters from `'A'` to `'Z'` and the digits from `'0'` to `'9'`.
This makes it possible to do arithmetic with characters.

```lean
def digitValue (c : Char) : Nat :=
  c.toNat - '0'.toNat

#eval digitValue '7' -- 7
```
