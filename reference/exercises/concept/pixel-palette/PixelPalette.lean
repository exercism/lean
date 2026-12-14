namespace PixelPalette

/- Returns the packed colour.
   Arguments:
   1. `r`: the red channel
   2. `g`: the green channel
   3. `b`: the blue channel
-/
def pack (r g b : UInt8) : UInt32 :=
  sorry -- replace `sorry` with your implementation

/- Returns the red channel of `colour`. -/
def red (colour : UInt32) : UInt8 :=
  sorry -- replace `sorry` with your implementation

/- Returns the green channel of `colour`. -/
def green (colour : UInt32) : UInt8 :=
  sorry -- replace `sorry` with your implementation

/- Returns the blue channel of `colour`. -/
def blue (colour : UInt32) : UInt8 :=
  sorry -- replace `sorry` with your implementation

/- Returns `colour` with every channel inverted. -/
def invert (colour : UInt32) : UInt32 :=
  sorry -- replace `sorry` with your implementation

/- Returns the average of two colours.
   Arguments:
   1. `a`: the first colour
   2. `b`: the second colour
-/
def blend (a b : UInt32) : UInt32 :=
  sorry -- replace `sorry` with your implementation

end PixelPalette
