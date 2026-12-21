# Instructions

The seven lanterns around the Arbiter do not all burn at once.
Some are lit and some are dark, and at every stroke of the hour the pattern changes by itself.
Sefa wants a record of every pattern, and an answer to the question of what drives them.

You write a state of the ring as a `BitVec 7`.
Bit `0` is the lantern of Dawn, bit `6` is the lantern of the Star, and a bit is `1` while its lantern is lit.

## 1. Light a lantern

Define `light`, a function with two parameters:

1. a state of the ring,
2. a lantern, as a `Fin 7`.

It returns the state in which that lantern is lit, and every other lantern is as it was.

```lean
#eval light 0b0000101#7 3 -- 0x0d#7
#eval light 0b0000101#7 0 -- 0x05#7
```

## 2. Count the lights

The other halls of the ruin have rings of their own, and not all of them have seven lanterns.

Define `countLit`, a function that takes a state of a ring of any width.
It returns the number of lanterns that are lit.

```lean
#eval countLit 0b1010011#7 -- 4
#eval countLit 0b000#3     -- 0
```

## 3. Turn the ring

Sefa notices that some patterns come back turned: every light has moved on by the same number of lanterns, from Dawn towards the Star, and a light that leaves the Star moves on to Dawn.

Define `turnsUntil`, a function with two parameters:

1. a state of the ring,
2. a target state.

It returns the smallest number of lanterns by which the lights of the first state have to move on to give the target, or `none` if no turn of the first state gives the target.

```lean
#eval turnsUntil 0b0000011#7 0b0001100#7 -- some 2
#eval turnsUntil 0b1000001#7 0b0000011#7 -- some 1
#eval turnsUntil 0b0000011#7 0b0000101#7 -- none
```

## 4. Split day and night

Dawn, Tide and Ember, the lanterns `0` to `2`, are the lanterns of the day.
Stone, Wind, Dusk and Star, the lanterns `3` to `6`, are the lanterns of the night.

Define `dayAndNight`, a function that takes a state of the ring.
It returns a pair: the state of the three lanterns of the day, and the state of the four lanterns of the night.
In both, the lantern with the lowest number is bit `0`.

```lean
#eval dayAndNight 0b1010011#7 -- (0x3#3, 0xa#4)
#eval dayAndNight 0b0001000#7 -- (0x0#3, 0x1#4)
```

## 5. Strike the hour

After a night of watching, you have the rule, and it is plain clockwork.
At the stroke of the hour, a lantern is lit if exactly one of its two neighbors was lit before the stroke, and dark otherwise.
The ring is closed, so Dawn and Star are neighbors.

Define `nextHour`, a function that takes a state of the ring.
It returns the state after the stroke of the hour.

```lean
#eval nextHour 0b0000001#7 -- 0x42#7
#eval nextHour 0b0000011#7 -- 0x47#7
```
