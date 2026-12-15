# Introduction

Many programs read text and turn it into data.
Lean has functions for every step of that work.

## Strings and characters

`toList` turns a string into a list of characters, and `String.ofList` turns it back.

```lean
#eval "Lean".toList                -- ['L', 'e', 'a', 'n']
#eval String.ofList ['o', 'k']     -- "ok"
```

Some list functions also work directly on strings.

```lean
#eval "Lean".map Char.toUpper                                     -- "LEAN"
#eval "Lean".any Char.isUpper                                     -- true
#eval "Lean".all Char.isAlpha                                     -- true
#eval "banana".foldl (fun n c => if c == 'a' then n + 1 else n) 0 -- 3
```

A `for` loop can go over the characters of a string.

```lean
def countVowels (s : String) : Nat := Id.run do
  let mut count := 0
  for c in s do
    if "aeiou".contains c then count := count + 1
  return count

#eval countVowels "programming" -- 3
```

## Splitting and joining

`splitOn` cuts a string at every occurrence of a separator.
`intercalate` does the opposite: it joins a list of strings, with a separator between them.

```lean
#eval "red,green,blue".splitOn ","            -- ["red", "green", "blue"]
#eval " and ".intercalate ["tea", "biscuits"] -- "tea and biscuits"
#eval String.join ["ab", "cd"]                -- "abcd"
```

`replace` swaps every occurrence of a piece of text for another.

```lean
#eval "2026-12-14".replace "-" "/" -- "2026/12/14"
```

## Slices

Some functions return a part of a string without copying it.
That part has the type `String.Slice`.
`.copy` turns a slice back into an ordinary `String`.

```lean
#eval "  hello  ".trimAscii.copy -- "hello"
#eval ("lambda".drop 2).copy     -- "mbda"
#eval ("lambda".take 3).copy     -- "lam"
```

`trimAscii` removes whitespace (spaces, tabs and line breaks) at both ends, `drop n` leaves out the first `n` characters, and `take n` keeps only the first `n`.

## Reading numbers

`toNat?` and `toInt?` read a number from a string.
They return `none` when the string is not a number.

```lean
#eval "42".toNat?   -- some 42
#eval "-7".toInt?   -- some (-7)
#eval "4 2".toNat?  -- none
```
