import LeanTest
import PixelPalette

open LeanTest

def pixelPaletteTests : TestSuite :=
  (TestSuite.empty "PixelPalette")
  |>.addTest "orange" (do
      return assertEqual ((0xFF8800 : UInt32)) (PixelPalette.pack 255 136 0)) (taskId := some 1)
  |>.addTest "black" (do
      return assertEqual ((0x000000 : UInt32)) (PixelPalette.pack 0 0 0)) (taskId := some 1)
  |>.addTest "white" (do
      return assertEqual ((0xFFFFFF : UInt32)) (PixelPalette.pack 255 255 255)) (taskId := some 1)
  |>.addTest "teal" (do
      return assertEqual ((0x008080 : UInt32)) (PixelPalette.pack 0 128 128)) (taskId := some 1)
  |>.addTest "pure blue" (do
      return assertEqual ((0x0000FF : UInt32)) (PixelPalette.pack 0 0 255)) (taskId := some 1)
  |>.addTest "the red channel of orange" (do
      return assertEqual ((255 : UInt8)) (PixelPalette.red ((0xFF8800 : UInt32)))) (taskId := some 2)
  |>.addTest "the green channel of orange" (do
      return assertEqual ((136 : UInt8)) (PixelPalette.green ((0xFF8800 : UInt32)))) (taskId := some 2)
  |>.addTest "the blue channel of orange" (do
      return assertEqual ((0 : UInt8)) (PixelPalette.blue ((0xFF8800 : UInt32)))) (taskId := some 2)
  |>.addTest "the red channel of a mixed color" (do
      return assertEqual ((18 : UInt8)) (PixelPalette.red ((0x123456 : UInt32)))) (taskId := some 2)
  |>.addTest "the green channel of a mixed color" (do
      return assertEqual ((52 : UInt8)) (PixelPalette.green ((0x123456 : UInt32)))) (taskId := some 2)
  |>.addTest "the blue channel of a mixed color" (do
      return assertEqual ((86 : UInt8)) (PixelPalette.blue ((0x123456 : UInt32)))) (taskId := some 2)
  |>.addTest "the red channel of black" (do
      return assertEqual ((0 : UInt8)) (PixelPalette.red ((0x000000 : UInt32)))) (taskId := some 2)
  |>.addTest "the green channel of black" (do
      return assertEqual ((0 : UInt8)) (PixelPalette.green ((0x000000 : UInt32)))) (taskId := some 2)
  |>.addTest "the blue channel of black" (do
      return assertEqual ((0 : UInt8)) (PixelPalette.blue ((0x000000 : UInt32)))) (taskId := some 2)
  |>.addTest "inverting orange" (do
      return assertEqual ((0x0077FF : UInt32)) (PixelPalette.invert ((0xFF8800 : UInt32)))) (taskId := some 3)
  |>.addTest "inverting black" (do
      return assertEqual ((0xFFFFFF : UInt32)) (PixelPalette.invert ((0x000000 : UInt32)))) (taskId := some 3)
  |>.addTest "inverting white" (do
      return assertEqual ((0x000000 : UInt32)) (PixelPalette.invert ((0xFFFFFF : UInt32)))) (taskId := some 3)
  |>.addTest "a mixed color" (do
      return assertEqual ((0xEDCBA9 : UInt32)) (PixelPalette.invert ((0x123456 : UInt32)))) (taskId := some 3)
  |>.addTest "red and blue" (do
      return assertEqual ((0x7F007F : UInt32)) (PixelPalette.blend ((0xFF0000 : UInt32)) ((0x0000FF : UInt32)))) (taskId := some 4)
  |>.addTest "a color with itself" (do
      return assertEqual ((0xFFFFFF : UInt32)) (PixelPalette.blend ((0xFFFFFF : UInt32)) ((0xFFFFFF : UInt32)))) (taskId := some 4)
  |>.addTest "black and white" (do
      return assertEqual ((0x7F7F7F : UInt32)) (PixelPalette.blend ((0x000000 : UInt32)) ((0xFFFFFF : UInt32)))) (taskId := some 4)
  |>.addTest "rounding down" (do
      return assertEqual ((0x182838 : UInt32)) (PixelPalette.blend ((0x102030 : UInt32)) ((0x203041 : UInt32)))) (taskId := some 4)
  |>.addTest "a small difference" (do
      return assertEqual ((0x000001 : UInt32)) (PixelPalette.blend ((0x000000 : UInt32)) ((0x000002 : UInt32)))) (taskId := some 4)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [pixelPaletteTests]
