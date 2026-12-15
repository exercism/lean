# Instructions

You are writing the software for a robot vacuum cleaner.
The robot moves around a room on a grid, and runs on a battery.

The exercise file already defines two types:

- `Direction`, with the constructors `north`, `south`, `east` and `west`,
- `Robot`, a structure with the fields `x` and `y` (the robot's position, as `Int`s) and `battery` (the battery level, a `Nat` from `0` to `100`).

Going north adds `1` to `y`, going south subtracts `1` from `y`, going east adds `1` to `x`, and going west subtracts `1` from `x`.

Every function in this exercise belongs to the namespace of one of these types, so that it can be called with dot notation.

## 1. Charge the battery

Charging adds `20` to the battery level, which can never go above `100`.

Define `Robot.charge`, a function that takes a robot.
It returns the robot after charging.

```lean
#eval ({ x := 0, y := 0, battery := 50 } : Robot).charge -- { x := 0, y := 0, battery := 70 }
#eval ({ x := 0, y := 0, battery := 90 } : Robot).charge -- { x := 0, y := 0, battery := 100 }
```

## 2. Turn around

Define `Direction.opposite`, a function that takes a direction.
It returns the opposite direction.

```lean
#eval Direction.north.opposite -- RobotVacuum.Direction.south
#eval Direction.west.opposite  -- RobotVacuum.Direction.east
```

## 3. Move

Moving one square uses `5` battery.
When the battery has less than `5`, the robot does not move.

Define `Robot.move`, a function with two parameters: a robot and a direction.
It returns the robot after trying to move one square in that direction.

```lean
#eval ({ x := 0, y := 0, battery := 50 } : Robot).move .north -- { x := 0, y := 1, battery := 45 }
#eval ({ x := 0, y := 0, battery := 4 } : Robot).move .north  -- { x := 0, y := 0, battery := 4 }
```

## 4. Clean a square

To clean around a spot, the robot moves north, then east, then south, then west.

Define `cleanSquare`, a function that takes a robot, in the namespace `Robot`.
This time the exercise file has no definition to fill in: open the namespace with `namespace Robot`, define `cleanSquare` inside it, and close it with `end Robot`.
It returns the robot after these four moves.
Write it as a pipeline with `|>.`.

```lean
#eval ({ x := 2, y := 3, battery := 50 } : Robot).cleanSquare -- { x := 2, y := 3, battery := 30 }
#eval ({ x := 2, y := 3, battery := 12 } : Robot).cleanSquare -- { x := 3, y := 4, battery := 2 }
```
