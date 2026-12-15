namespace PixelPalette

/-- Returns the packed color.
   Arguments:
   1. `r`: the red channel
   2. `g`: the green channel
   3. `b`: the blue channel
-/
def pack (r g b : UInt8) : UInt32 :=
  sorry --remove this line and implement the function

/-- Returns the red channel of `color`. -/
def red (color : UInt32) : UInt8 :=
  sorry --remove this line and implement the function

/-- Returns the green channel of `color`. -/
def green (color : UInt32) : UInt8 :=
  sorry --remove this line and implement the function

/-- Returns the blue channel of `color`. -/
def blue (color : UInt32) : UInt8 :=
  sorry --remove this line and implement the function

/-- Returns `color` with every channel inverted. -/
def invert (color : UInt32) : UInt32 :=
  sorry --remove this line and implement the function

/-- Returns the average of two colors.
   Arguments:
   1. `a`: the first color
   2. `b`: the second color
-/
def blend (a b : UInt32) : UInt32 :=
  sorry --remove this line and implement the function

end PixelPalette
