# About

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

A string never changes.
Every function below that "changes" a string returns a new string, and leaves the old one as it was.

## Joining strings

`++` joins two strings together.
Lean keeps `+` for numbers, so `"a" + "b"` is an error.

```lean
#eval "Hello, " ++ "world" -- "Hello, world"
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
`<` compares strings character by character, by code point, so uppercase letters come before lowercase ones.

```lean
#eval "apple" == "apple" -- true
#eval "apple" < "banana" -- true
#eval "Zoo" < "apple"    -- true
```

## Changing case

```lean
#eval "Lean".toUpper    -- "LEAN"
#eval "Lean".toLower    -- "lean"
#eval "lean".capitalize -- "Lean"
```

`capitalize` only changes the first character.
Like the `Char` functions, these only change the letters `a` to `z` and `A` to `Z`.

## Numbers as strings

A number is not a string, and `++` does not convert it for you.
`toString` turns a number into a string.

```lean
#eval toString 42 ++ " apples" -- "42 apples"
```

## String interpolation

Joining many pieces with `++` gets hard to read.
**String interpolation** builds a string from a template instead.
Write `s!` before the opening quote, and put any expression between `{` and `}`.
Each expression is computed, and turned into a string with `toString`.

```lean
def apples : Nat := 3

#eval s!"I have {apples} apples."        -- "I have 3 apples."
#eval s!"Twice as many is {apples * 2}." -- "Twice as many is 6."
```

It is the `f"…"` string of Python, or the template literal of JavaScript.
Without the `s!`, the braces are ordinary characters.

```lean
#eval "I have {apples} apples." -- "I have {apples} apples."
```

## The same functions, written out

`String.append` does the same as `++`, as a function.

```lean
#eval String.append "Hello, " "world" -- "Hello, world"
```

## No index notation

Lean has no `s[0]` for strings.
A string is stored in the UTF-8 encoding, where a character takes from one to four bytes, so finding "the character number 3" means walking through the string from its start.
The concept on string processing shows the tools for working inside a string: turning it into a list of characters, splitting it, and trimming it.

For a quick look, `front` and `back` give the first and the last character.
For an empty string, they give the character `'A'`, because they have to return something.

```lean
#eval "Lean".front -- 'L'
#eval "Lean".back  -- 'n'
#eval "".front     -- 'A'
```

## Strings over several lines

A string literal can contain line breaks.
A backslash at the end of a line removes the line break and the indentation of the next line, which lets a long string be written over several lines of code.

```lean
def longLine : String := "one, \
  two"

#eval longLine -- "one, two"
```

## Raw strings

In a raw string, written `r"…"`, a backslash is an ordinary character.

```lean
#eval r"C:\new".length -- 6
```
