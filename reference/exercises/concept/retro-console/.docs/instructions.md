# Instructions

You are writing an emulator for an old games console.
Its processor works with 8-bit registers, which hold `UInt8` values.

## 1. Increment a register

Define `increment`, a function that takes the value of a register.
It returns the value after adding one, as the console would.

```lean
#eval increment 41  -- 42
#eval increment 255 -- 0
```

## 2. Add with a carry

When an addition goes past `255`, the console sets its carry flag.

Define `addWithCarry`, a function with two parameters, two register values.
It returns their sum as the console computes it, and whether the true sum was larger than `255`.

```lean
#eval addWithCarry 100 50  -- (150, false)
#eval addWithCarry 200 100 -- (44, true)
```

## 3. Read a signed value

Some instructions read a register as a signed number from `-128` to `127`.

Define `toSigned`, a function that takes the value of a register.
It returns its value as a signed number, as an `Int`.

```lean
#eval toSigned 100 -- 100
#eval toSigned 200 -- -56
```

## 4. Build an address

The console's memory addresses have 16 bits.
An address is stored in two registers: the high byte and the low byte.
The address is the high byte times `256`, plus the low byte.

Define `address`, a function with two parameters:

1. the high byte,
2. the low byte.

It returns the address as a `UInt16`.

```lean
#eval address 0x12 0x34 -- 4660
#eval address 255 255   -- 65535
```

## 5. Run a timer

The console has a timer register that goes down by one at every frame of the game, and wraps around below `0`.

Define `tick`, a function with two parameters:

1. the value of the timer register,
2. the number of frames that passed, as a `Nat`.

It returns the value of the timer register after those frames.

```lean
#eval tick 10 3 -- 7
#eval tick 2 5  -- 253
```
