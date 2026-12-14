namespace PixelPalette

def pack (r g b : UInt8) : UInt32 :=
  (r.toUInt32 <<< 16) ||| (g.toUInt32 <<< 8) ||| b.toUInt32

def red (colour : UInt32) : UInt8 :=
  ((colour >>> 16) &&& 0xFF).toUInt8

def green (colour : UInt32) : UInt8 :=
  ((colour >>> 8) &&& 0xFF).toUInt8

def blue (colour : UInt32) : UInt8 :=
  (colour &&& 0xFF).toUInt8

def invert (colour : UInt32) : UInt32 :=
  colour ^^^ 0xFFFFFF

def blend (a b : UInt32) : UInt32 :=
  let average := fun (x y : UInt8) => ((x.toNat + y.toNat) / 2).toUInt8
  pack (average (red a) (red b)) (average (green a) (green b)) (average (blue a) (blue b))

end PixelPalette
