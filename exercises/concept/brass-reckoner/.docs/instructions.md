# Instructions

Off the star hall, behind a door that everyone had taken for a part of the wall, is a round room with one thing in it: a reckoning machine of brass, as tall as the room, with Ilva's notes pinned to its side.
She was here, and she spent days learning how it counts.
Each of its dials holds a `UInt8`: it counts from `0` to `255`, and then starts again.

## 1. Advance a dial

Define `increment`, a function that takes the reading of a dial.
It returns the reading after one more click, as the dial shows it.

```lean
#eval increment 41  -- 42
#eval increment 255 -- 0
```

## 2. Add with a carry

When a sum goes past `255`, the reckoner rings a small bell: the carry.

Define `addWithCarry`, a function that takes the readings of two dials.
It returns their sum as the reckoner shows it, and whether the true sum was larger than `255`.

```lean
#eval addWithCarry 100 50  -- (150, false)
#eval addWithCarry 200 100 -- (44, true)
```

## 3. Read a signed value

Ilva's notes say that the reckoner reads some dials as signed numbers, from `-128` to `127`.

Define `toSigned`, a function that takes the reading of a dial.
It returns the reading as a signed number, as an `Int`.

```lean
#eval toSigned 100 -- 100
#eval toSigned 200 -- -56
```

## 4. Find a drawer

Under the dials are rows of small numbered drawers, far more than one dial can count.
The reckoner points to a drawer with two dials: the number of the drawer is the high dial times `256`, plus the low dial.

Define `drawer`, a function with two parameters:

1. the reading of the high dial,
2. the reading of the low dial.

It returns the number of the drawer, as a `UInt16`.

```lean
#eval drawer 0x12 0x34 -- 4660
#eval drawer 255 255   -- 65535
```

## 5. Run the countdown

One dial runs backwards: it goes down by one at every tick of the reckoner's clock, and wraps around below `0`.

Define `countdown`, a function with two parameters:

1. the reading of the countdown dial,
2. the number of ticks that passed, as a `Nat`.

It returns the reading of the dial after those ticks.

```lean
#eval countdown 10 3 -- 7
#eval countdown 2 5  -- 253
```
