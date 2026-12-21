# Instructions

Behind the door with the prisms, inside the reckoner, hang spools of thin brass tape, punched with holes from end to end.
Every row across the tape has room for eight holes, so a row is a byte, and a tape is a `ByteArray`.
Ilva's notes say how the Builders wrote on tape, and you want to read what the machine was told.

## 1. Sum the rows

The reckoner checks a piece of tape with a single dial: it adds up all the rows, and the dial starts again after `255`, as every dial of the machine does.

Define `checksum`, a function that takes a tape.
It returns what the dial shows after all the rows of the tape.

```lean
#eval checksum (ByteArray.mk #[72, 105, 33]) -- 210
#eval checksum (ByteArray.mk #[200, 100])    -- 44
```

## 2. Read a number

A number takes two rows on the tape: the first row is its high byte, and the second is its low byte.

Define `readNumber`, a function with two parameters:

1. a tape,
2. the position of a row, where the first row has position `0`.

It returns the number that starts at that row, as a `UInt16`, or `none` if the tape ends before the number does.

```lean
#eval readNumber (ByteArray.mk #[9, 1, 44]) 1 -- some 300
#eval readNumber (ByteArray.mk #[9, 1, 44]) 2 -- none
```

## 3. Punch a strip

The Builders wrote a text on the tape as a strip, which has three parts:

1. a number, as in task 2: how many bytes the text takes in UTF-8,
2. the bytes of the text in UTF-8,
3. one row with the checksum of the bytes of the text.

Define `punch`, a function that takes a text.
It returns the strip for that text.
No text of the Builders takes more than `65535` bytes.

```lean
#eval punch "Hi!" -- [0, 3, 72, 105, 33, 210]
#eval punch ""    -- [0, 0, 0]
```

## 4. Read a strip

Define `readStrip`, a function with two parameters:

1. a tape,
2. the position of the row where a strip starts.

It returns a pair in a `some`: the text of the strip, and the position of the row after the strip.
It returns `none` if the tape ends before the strip does, if the checksum on the strip is not the checksum of its bytes, or if the bytes are not a text in UTF-8.

```lean
#eval readStrip (ByteArray.mk #[0, 3, 72, 105, 33, 210]) 0    -- some ("Hi!", 6)
#eval readStrip (ByteArray.mk #[7, 0, 2, 110, 111, 221, 7]) 1 -- some ("no", 6)
#eval readStrip (ByteArray.mk #[0, 3, 72, 105, 33, 211]) 0    -- none
```

## 5. Read a tape

A tape holds strip after strip, from its first row on.

Define `readTape`, a function that takes a tape.
It returns the texts of its strips, in order.
It stops at the end of the tape, or at the first strip that cannot be read.

```lean
#eval readTape (punch "oil" ++ punch "the third wheel") -- ["oil", "the third wheel"]
#eval readTape (punch "oil" ++ ByteArray.mk #[0, 9, 1]) -- ["oil"]
```
