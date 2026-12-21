# About

Many programs read text and turn it into data: a line of a log, a date, a list of numbers separated by commas.
The work usually has the same steps: cut the text into pieces, clean each piece, and read what it holds.

A Lean `String` has no index notation, so you do not process a text by counting positions.
You use functions that work on the whole string, or you go through its characters.

## Splitting and joining

`splitOn` cuts a string at every occurrence of a separator, and returns the list of the pieces.
`intercalate` does the opposite: it joins a list of strings, with a separator between them.

```lean
#eval "red,green,blue".splitOn ","            -- ["red", "green", "blue"]
#eval "red".splitOn ","                       -- ["red"]
#eval " and ".intercalate ["tea", "biscuits"] -- "tea and biscuits"
```

Note the odd order of `intercalate`: the separator comes before the dot, and the list after.

The result of `splitOn` is a list, so everything that you know about lists applies: pattern matching, `map`, `getLast?` and the rest.

```lean
def firstField (line : String) : String :=
  match line.splitOn "," with
  | first :: _ => first
  | [] => ""

#eval firstField "red,green,blue" -- "red"
```

`replace` swaps every occurrence of a piece of text for another.

```lean
#eval "2026-12-14".replace "-" "/" -- "2026/12/14"
```

## Slices

A piece of text often has spaces around it that must go.
`trimAscii` removes whitespace (spaces, tabs and line breaks) at both ends.

Its result is not a `String`.
Functions that return a part of a string do not copy the characters: they return a **slice**, a view of a part of the original string, of the type `String.Slice`.
`.copy` turns a slice into an ordinary `String`.

```lean
#eval "  hello  ".trimAscii.copy -- "hello"
#eval ("lambda".drop 2).copy     -- "mbda"
#eval ("lambda".take 3).copy     -- "lam"
```

`drop n` leaves out the first `n` characters, and `take n` keeps only the first `n`.

~~~~exercism/caution
When Lean says that it expected a `String` and found a `String.Slice`, a `.copy` is missing.
~~~~

## Strings and characters

Some list functions work directly on strings, character by character.

```lean
#eval "Lean".map Char.toUpper                                     -- "LEAN"
#eval "Lean".any Char.isUpper                                     -- true
#eval "Lean".all Char.isAlpha                                     -- true
#eval "banana".foldl (fun n c => if c == 'a' then n + 1 else n) 0 -- 3
```

Here `map` takes a function from a character to a character, and returns a string.

For anything else, `toList` turns a string into a list of characters, and `String.ofList` turns it back.

```lean
#eval "Lean".toList            -- ['L', 'e', 'a', 'n']
#eval String.ofList ['o', 'k'] -- "ok"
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

## Reading numbers

`toNat?` and `toInt?` read a number from a string.
The text may not be a number at all, so they return an option.

```lean
#eval "42".toNat?  -- some 42
#eval "-7".toInt?  -- some (-7)
#eval "4 2".toNat? -- none
#eval "".toNat?    -- none
```

They do not ignore spaces: trim the text first.

## More ways to cut

```lean
#eval String.join ["ab", "cd"]                               -- "abcd"
#eval "a b  c".splitOn " "                                   -- ["a", "b", "", "c"]
#eval ("a b  c".split Char.isWhitespace).toList.map (·.copy) -- ["a", "b", "", "c"]
#eval "line one\nline two".splitOn "\n"                      -- ["line one", "line two"]
#eval ("lambda".dropEnd 2).copy                              -- "lamb"
#eval ("lambda".takeEnd 2).copy                              -- "da"
#eval ("xxhixx".dropWhile (· == 'x')).copy                   -- "hixx"
```

Two separators in a row give an empty piece, as the second line shows.
`filter (· != "")` removes such pieces.

## Finding text

```lean
#eval "captain's log".startsWith "cap" -- true
#eval "captain's log".endsWith "log"   -- true
#eval "captain's log".contains "'s"    -- true
```

## Why slices?

Copying text costs time and memory, and code that cuts a text into smaller and smaller parts would copy most of it many times.
A slice only records where a part starts and ends.
Many `String` functions also accept a slice, so a chain such as `s.trimAscii.take 3` copies nothing until the final `.copy`.

## Characters and bytes

`length` counts characters.
In memory, a string is stored in the UTF-8 encoding, where a character takes from one to four bytes, which is why a string has no cheap "character number `i`".

```lean
#eval "né".length       -- 2
#eval "né".utf8ByteSize -- 3
```

## Building a string in a loop

```lean
def initials (name : String) : String := Id.run do
  let mut result := ""
  for word in name.splitOn " " do
    if let some c := word.toList.head? then
      result := result.push c.toUpper
  return result

#eval initials "ilva quill" -- "IQ"
```
