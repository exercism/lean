namespace PixelPalette

def pack (r g b : UInt8) : UInt32 :=
  (r.toUInt32 <<< 16) ||| (g.toUInt32 <<< 8) ||| b.toUInt32

def red (color : UInt32) : UInt8 :=
  ((color >>> 16) &&& 0xFF).toUInt8

def green (color : UInt32) : UInt8 :=
  ((color >>> 8) &&& 0xFF).toUInt8

def blue (color : UInt32) : UInt8 :=
  (color &&& 0xFF).toUInt8

def invert (color : UInt32) : UInt32 :=
  color ^^^ 0xFFFFFF

def average (x y : UInt8) : UInt8 :=
  ((x.toNat + y.toNat) / 2).toUInt8

def blend (a b : UInt32) : UInt32 :=
  pack (average (red a) (red b)) (average (green a) (green b)) (average (blue a) (blue b))

end PixelPalette
