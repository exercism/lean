# Instructions

You are helping an astronomy club draw a star chart.
On the chart, every position is a pair of whole numbers `(x, y)`, which can be negative.
In Lean, a position has the type `Int × Int`.

## 1. Move a point

Define `moveBy`, a function with three parameters: a position, a horizontal step, and a vertical step.
It returns the position after moving by both steps.

```lean
#eval moveBy (2, 3) 1 (-1) -- (3, 2)
#eval moveBy (0, 0) (-4) 5 -- (-4, 5)
```

## 2. Measure the distance

To compare distances on the chart, the club uses the squared distance: the horizontal difference squared, plus the vertical difference squared.

Define `distanceSquared`, a function that takes two positions.
It returns their squared distance.

```lean
#eval distanceSquared (0, 0) (3, 4)  -- 25
#eval distanceSquared (1, 1) (-1, 2) -- 5
```

## 3. Find the axis

The center of the chart, `(0, 0)`, is called the origin.
The x-axis is the line of positions where `y` is `0`, and the y-axis is the line of positions where `x` is `0`.

Define `axisName`, a function that takes a position.
It returns `"origin"`, `"x-axis"` or `"y-axis"` when the position is on one of those, and `"none"` otherwise.

```lean
#eval axisName (0, 0)  -- "origin"
#eval axisName (5, 0)  -- "x-axis"
#eval axisName (2, -3) -- "none"
```

## 4. Find the closer star

A star is a name and a position, with the type `String × Int × Int`.

Define `closerStar`, a function with three parameters: your position, and two stars.
It returns a pair: the name of the star that is closer to you, and its squared distance from you.
When both stars are equally far away, it returns the first one.

```lean
#eval closerStar (0, 0) ("Vega", 3, 4) ("Deneb", 1, 1)  -- ("Deneb", 2)
#eval closerStar (0, 0) ("Vega", 1, 0) ("Deneb", 0, -1) -- ("Vega", 1)
```
