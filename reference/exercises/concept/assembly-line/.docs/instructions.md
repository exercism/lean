# Instructions

You maintain the software of a toy factory.
Every toy part has a serial number, and every station on the assembly line changes it.

The stub already defines the four stations, as functions from the old serial number to the new one:

- `cut` doubles the serial number,
- `polish` adds `3`,
- `paint` multiplies it by `10`,
- `pack` adds `1`.

On the factory floor, the stations always come in this order: cut, polish, paint, pack.

## 1. Combine two stations

Some parts arrive already cut, and only need polishing and painting.

Define `polishAndPaint`, a function from a serial number to a serial number.
It polishes the part, and then paints it.
Use composition, without naming the part.

```lean
#eval polishAndPaint 4 -- 70
#eval polishAndPaint 0 -- 30
```

## 2. Run the full line

Define `fullLine`, a function that takes a serial number.
It returns the serial number after the part has gone through all four stations, in order.

```lean
#eval fullLine 4 -- 111
#eval fullLine 0 -- 31
```

## 3. Add a special station

For special orders, the factory adds one extra station to the line, between painting and packing.

Define `customLine`, a function that takes the extra station.
It returns the whole line with the extra station in place, as a single function from a serial number to a serial number.

```lean
#eval customLine (· + 5) 4 -- 116
#eval customLine (· * 2) 0 -- 61
```

## 4. Inspect the parts

The inspector accepts a finished part when its final serial number is divisible by `3`.

Define `passesInspection`, a function that takes a serial number.
It returns `true` when the part, after the full line, is accepted.

```lean
#eval passesInspection 4 -- true
#eval passesInspection 5 -- false
```
