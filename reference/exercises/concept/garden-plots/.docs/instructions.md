# Instructions

You help run a community garden.
Each plot in the garden has one of three shapes:

- a rectangle, with a width and a length,
- a square, with the length of its side,
- an L-shape: a square with a smaller square cut out of one corner, given by the side of the outer square and the side of the cut-out square.

All lengths are in whole meters.

## 1. Define the plots

Define a type `Plot`, with three constructors:

- `rectangle`, with two `Nat`s, the width and the length,
- `square`, with one `Nat`, the side,
- `lShape`, with two `Nat`s, the side of the outer square and the side of the cut-out square.

The tests show values of the type and compare them with `==`, so the type needs `deriving Repr, BEq`.
Name it exactly `Plot`, and define it above the functions that use it: Lean does not report a misspelled or misplaced type name as unknown, but quietly treats it as a type variable, and the errors then appear in other places.

```lean
#eval Plot.square 3 -- GardenPlots.Plot.square 3
#eval Plot.rectangle 2 5 == Plot.rectangle 2 5 -- true
```

## 2. Calculate the area

Define `area`, a function that takes a plot.
It returns the plot's area in square meters.

```lean
#eval area (Plot.rectangle 2 5) -- 10
#eval area (Plot.lShape 4 1)    -- 15
```

## 3. Calculate the fence length

Every plot has a fence along its whole outside edge.
The outside edge of an L-shape is exactly as long as the outside edge of its outer square.

Define `fenceLength`, a function that takes a plot.
It returns the length of the plot's fence in meters.

```lean
#eval fenceLength (Plot.rectangle 2 5) -- 14
#eval fenceLength (Plot.lShape 4 1)    -- 16
```

## 4. Resize a plot

When the garden grows, plots grow too: every length of a plot is multiplied by the same factor.

Define `resize`, a function with two parameters: a plot and a factor.
It returns the resized plot, which has the same shape.

```lean
#eval resize (Plot.square 3) 2   -- GardenPlots.Plot.square 6
#eval resize (Plot.lShape 4 1) 3 -- GardenPlots.Plot.lShape 12 3
```

## 5. Pick the larger plot

Define `largerPlot`, a function that takes two plots.
It returns the plot with the larger area, or the first plot when both areas are equal.

```lean
#eval largerPlot (Plot.square 3) (Plot.rectangle 2 5) -- GardenPlots.Plot.rectangle 2 5
#eval largerPlot (Plot.square 4) (Plot.rectangle 2 8) -- GardenPlots.Plot.square 4
```
