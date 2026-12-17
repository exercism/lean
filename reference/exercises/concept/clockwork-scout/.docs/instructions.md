# Instructions

Some passages of the ruin are too low for a person.
Brann opens his pack and sets a brass beetle on the floor: a clockwork scout that walks where he sends it, for as long as its spring holds.
He leaves the steering to you.

The exercise file already defines two types:

- `Direction`, with the constructors `north`, `south`, `east` and `west`,
- `Scout`, a structure with the fields `x` and `y` (the scout's position on the floor grid, as `Int`s) and `spring` (how far the spring is wound, a `Nat` from `0` to `100`).

Going north adds `1` to `y`, going south subtracts `1` from `y`, going east adds `1` to `x`, and going west subtracts `1` from `x`.

Every function in this exercise belongs to the namespace of one of these types, so that it can be called with dot notation.

## 1. Wind the spring

A turn of the key adds `20` to the spring, which can never go above `100`.

Define `wind`, a function that takes a scout, in the namespace `Scout`.
The exercise file has no definition to fill in for this one, and the name is not to be written with a dot: put the definition in a `namespace` block of its own.
It returns the scout after one turn of the key.

```lean
#eval ({ x := 0, y := 0, spring := 50 } : Scout).wind -- { x := 0, y := 0, spring := 70 }
#eval ({ x := 0, y := 0, spring := 90 } : Scout).wind -- { x := 0, y := 0, spring := 100 }
```

## 2. Turn around

Define `Direction.opposite`, a function that takes a direction.
It returns the opposite direction.

```lean
#eval Direction.north.opposite -- ClockworkScout.Direction.south
#eval Direction.west.opposite  -- ClockworkScout.Direction.east
```

## 3. Move

Moving one square uses `5` of the spring.
When the spring has less than `5` left, the scout does not move.

Define `Scout.move`, a function with two parameters: a scout and a direction.
It returns the scout after trying to move one square in that direction.

```lean
#eval ({ x := 0, y := 0, spring := 50 } : Scout).move .north -- { x := 0, y := 1, spring := 45 }
#eval ({ x := 0, y := 0, spring := 4 } : Scout).move .north  -- { x := 0, y := 0, spring := 4 }
```

## 4. Circle a pillar

To look at a pillar from all sides, the scout moves north, then east, then south, then west.

Define `Scout.circlePillar`, a function that takes a scout.
It returns the scout after these four moves.

```lean
#eval ({ x := 2, y := 3, spring := 50 } : Scout).circlePillar -- { x := 2, y := 3, spring := 30 }
#eval ({ x := 2, y := 3, spring := 12 } : Scout).circlePillar -- { x := 3, y := 4, spring := 2 }
```
