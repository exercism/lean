namespace GardenPlots

-- Define the `Plot` type here, with the constructors `rectangle`, `square` and `lShape`.

/-- Returns the area of `plot`, in square meters. -/
def area (plot : Plot) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the length of the fence around `plot`, in meters. -/
def fenceLength (plot : Plot) : Nat :=
  sorry --remove this line and implement the function

/-- Returns the plot with every length multiplied by a factor.
   Arguments:
   1. `plot`: the plot to resize
   2. `factor`: the factor to multiply every length by
-/
def resize (plot : Plot) (factor : Nat) : Plot :=
  sorry --remove this line and implement the function

/-- Returns the plot with the larger area, or the first one when the areas are equal.
   Arguments:
   1. `a`: the first plot
   2. `b`: the second plot
-/
def largerPlot (a b : Plot) : Plot :=
  sorry --remove this line and implement the function

end GardenPlots
