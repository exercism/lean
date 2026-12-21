# Introduction

A byte is a number from `0` to `255`, a `UInt8`.
Files, pictures, sounds and everything that travels over a network are sequences of bytes.
A `ByteArray` holds such a sequence: it works like an `Array UInt8`, but packs its bytes one right after the other, so it takes far less memory.

## Creating byte arrays

`ByteArray.empty` has no bytes, and `ByteArray.mk` wraps an array of bytes.
`#eval` shows a byte array like a list.

```lean
def start : ByteArray := ByteArray.empty

def notes : ByteArray := ByteArray.mk #[72, 105, 33]

#eval start -- []
#eval notes -- [72, 105, 33]
```

## Reading bytes

`size` is the number of bytes, and the index notations of arrays work too.
`extract` copies the bytes from one position up to, but not including, another.

```lean
#eval notes.size        -- 3
#eval notes[0]!         -- 72
#eval notes[5]?         -- none
#eval notes.extract 1 3 -- [105, 33]
#eval notes.extract 2 9 -- [33]
```

`toList` gives the bytes as a list, and `data` gives them as an array.

```lean
#eval notes.toList.map (·.toNat) -- [72, 105, 33]
#eval notes.data.reverse         -- #[33, 105, 72]
```

## Building and changing

`push` adds a byte at the end, `++` joins two byte arrays, and `set!` replaces the byte at an index.
Like every value, a byte array does not change: each of these gives a new one.

```lean
#eval notes.push 7     -- [72, 105, 33, 7]
#eval notes ++ notes   -- [72, 105, 33, 72, 105, 33]
#eval notes.set! 0 74  -- [74, 105, 33]
#eval notes            -- [72, 105, 33]
```

## Going through the bytes

A `for` loop visits the bytes in order, and `foldl` works as on a list.

```lean
def countAbove (limit : UInt8) (bytes : ByteArray) : Nat := Id.run do
  let mut count := 0
  for byte in bytes do
    if byte > limit then
      count := count + 1
  return count

#eval countAbove 50 notes -- 2
#eval notes.foldl (fun largest byte => if byte > largest then byte else largest) 0 -- 105
```

## Text

A `String` is stored as bytes in the UTF-8 encoding, and `toUTF8` gives those bytes.
A character takes from one to four bytes, so the number of bytes can be larger than the length of the string.

```lean
#eval "Hi!".toUTF8       -- [72, 105, 33]
#eval "né".toUTF8        -- [110, 195, 169]
#eval "né".length        -- 2
#eval "né".toUTF8.size   -- 3
```

Not every sequence of bytes is a text, so the way back, `String.fromUTF8?`, returns an `Option`.

```lean
#eval String.fromUTF8? notes                     -- some "Hi!"
#eval String.fromUTF8? (ByteArray.mk #[110, 195]) -- none
```

## Numbers of more than one byte

A number that does not fit in a byte is stored in several, and a format has to say in which order.
With the high byte first, the bytes `1` and `44` stand for `1 * 256 + 44`.
Shifts and masks put such a number together, and take it apart again.

```lean
def join (high low : UInt8) : UInt16 :=
  (high.toUInt16 <<< 8) ||| low.toUInt16

def split (number : UInt16) : UInt8 × UInt8 :=
  ((number >>> 8).toUInt8, (number &&& 0xFF).toUInt8)

#eval join 1 44 -- 300
#eval split 300 -- (1, 44)
```
