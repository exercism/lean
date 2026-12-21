# Introduction

Open a photo, a song or a saved game in a text editor, and you see a jumble of odd symbols.
That is because these files are not text.
They are **binary data**: long rows of small numbers, whose meaning is fixed by the format of the file.

Each of those small numbers is a **byte**: eight bits, which gives a number from `0` to `255`.
In Lean, a byte is a `UInt8`.
Everything that a computer stores on a disk or sends over a network is, in the end, a sequence of bytes.
Even a text is stored that way, as you will see below.

A `ByteArray` holds such a sequence.
It works like an `Array UInt8`, with a difference in how it is stored: its bytes sit side by side in memory, each one taking exactly one byte of room.
So a `ByteArray` of a million bytes takes about a million bytes, where a plain array would take several times more.

## Creating byte arrays

`ByteArray.empty` has no bytes, and `ByteArray.mk` wraps an array of bytes.
`#eval` shows a byte array between square brackets, like a list.

```lean
def start : ByteArray := ByteArray.empty

def notes : ByteArray := ByteArray.mk #[72, 105, 33]

#eval start -- []
#eval notes -- [72, 105, 33]
```

The numbers in `#[72, 105, 33]` are `UInt8` values, because that is what `ByteArray.mk` expects.

## Reading bytes

What you know about arrays carries over.
`size` is the number of bytes, and the three index notations work as they do on an array.

```lean
#eval notes.size -- 3
#eval notes[0]!  -- 72
#eval notes[2]?  -- some 33
#eval notes[5]?  -- none
```

Binary formats are full of instructions such as "the next four bytes are the length".
`extract` is the tool for that: it copies the bytes from one position up to, but not including, another.
If the second position lies beyond the end, `extract` stops at the end.

```lean
#eval notes.extract 1 3 -- [105, 33]
#eval notes.extract 0 1 -- [72]
#eval notes.extract 2 9 -- [33]
```

When you want the functions of lists or arrays, `toList` gives the bytes as a list, and `data` gives them as an array.

```lean
#eval notes.toList.map (·.toNat) -- [72, 105, 33]
#eval notes.data.reverse         -- #[33, 105, 72]
```

## Building and changing

`push` adds a byte at the end, `++` joins two byte arrays, and `set!` replaces the byte at an index.

```lean
#eval notes.push 7    -- [72, 105, 33, 7]
#eval notes ++ notes  -- [72, 105, 33, 72, 105, 33]
#eval notes.set! 0 74 -- [74, 105, 33]
#eval notes           -- [72, 105, 33]
```

Look at the last line.
Like every value in Lean, a byte array does not change: `push`, `++` and `set!` each give a new byte array, and `notes` is still what it was.

## Going through the bytes

A `for` loop visits the bytes in order, from the first to the last.

```lean
def countAbove (limit : UInt8) (bytes : ByteArray) : Nat := Id.run do
  let mut count := 0
  for byte in bytes do
    if byte > limit then
      count := count + 1
  return count

#eval countAbove 50 notes  -- 2
#eval countAbove 100 notes -- 1
```

`foldl` works as on a list: it carries a result from byte to byte.
This one keeps the largest byte it has seen.

```lean
#eval notes.foldl (fun largest byte => if byte > largest then byte else largest) 0 -- 105
```

## Text is bytes too

A computer has no special storage for letters.
A text is stored as bytes, and an **encoding** is the agreement on which bytes stand for which characters.
The encoding that Lean uses, and nearly all of the web with it, is called **UTF-8**.

`toUTF8` gives the bytes of a string.

```lean
#eval "Hi!".toUTF8 -- [72, 105, 33]
```

So the byte array `notes` from the examples above was the text `Hi!` all along: `72` stands for `H`, `105` for `i` and `33` for `!`.

The common English letters, the digits and the usual punctuation take one byte each.
Every other character takes two, three or four bytes.
That is why the number of bytes of a string can be larger than its length.

```lean
#eval "né".toUTF8      -- [110, 195, 169]
#eval "né".length      -- 2
#eval "né".toUTF8.size -- 3
```

Here `110` is the `n`, and the two bytes `195` and `169` together are the `é`.

The way back is `String.fromUTF8?`.
Not every sequence of bytes is a text, so it returns an `Option`.
In the second example below, the byte `195` announces a character of two bytes, and then the data ends.

```lean
#eval String.fromUTF8? notes                      -- some "Hi!"
#eval String.fromUTF8? (ByteArray.mk #[110, 195]) -- none
```

~~~~exercism/caution
Count in bytes when you work with bytes, and in characters when you work with text.
A format that says "a name of 5 bytes" means `toUTF8.size`, and not `length`.
~~~~

## Numbers of more than one byte

A byte stops at `255`.
A larger number is stored in several bytes, in the same way that a number above nine is written with several digits.

Take the two bytes `1` and `44`.
Read as "digits" that each go up to `255`, they stand for `1 * 256 + 44`, which is `300`.
The byte that counts for more is the **high byte**, and the other one is the **low byte**.

| byte | value | counts for |
| ---- | ----- | ---------- |
| high | `1`   | `256`      |
| low  | `44`  | `44`       |

Together, that makes `300`.

A format has to say in which order the bytes are stored, because both orders are in use.
In the examples here, the high byte comes first.

Shifts and masks do the work.
To put a number together, shift the high byte eight bits to the left and add the low byte with `|||`.
To take it apart, shift right by eight bits for the high byte, and keep only the low eight bits with `&&& 0xFF` for the low byte.

```lean
def join (high low : UInt8) : UInt16 :=
  (high.toUInt16 <<< 8) ||| low.toUInt16

def split (number : UInt16) : UInt8 × UInt8 :=
  ((number >>> 8).toUInt8, (number &&& 0xFF).toUInt8)

#eval join 1 44 -- 300
#eval split 300 -- (1, 44)
```

Both bytes are turned into a `UInt16` before the shift.
A `UInt8` has room for eight bits only, so shifting it eight places to the left would push every bit out.
