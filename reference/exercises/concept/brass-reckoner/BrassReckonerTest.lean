import LeanTest
import BrassReckoner

open LeanTest

def brassReckonerTests : TestSuite :=
  (TestSuite.empty "BrassReckoner")
  |>.addTest "an ordinary value" (do
      return assertEqual ((42 : UInt8)) (BrassReckoner.increment 41)) (taskId := some 1)
  |>.addTest "wraps around" (do
      return assertEqual ((0 : UInt8)) (BrassReckoner.increment 255)) (taskId := some 1)
  |>.addTest "from zero" (do
      return assertEqual ((1 : UInt8)) (BrassReckoner.increment 0)) (taskId := some 1)
  |>.addTest "no carry" (do
      return assertEqual (((150 : UInt8), false)) (BrassReckoner.addWithCarry 100 50)) (taskId := some 2)
  |>.addTest "a carry" (do
      return assertEqual (((44 : UInt8), true)) (BrassReckoner.addWithCarry 200 100)) (taskId := some 2)
  |>.addTest "exactly the largest value" (do
      return assertEqual (((255 : UInt8), false)) (BrassReckoner.addWithCarry 155 100)) (taskId := some 2)
  |>.addTest "just past the largest value" (do
      return assertEqual (((0 : UInt8), true)) (BrassReckoner.addWithCarry 156 100)) (taskId := some 2)
  |>.addTest "the largest values" (do
      return assertEqual (((254 : UInt8), true)) (BrassReckoner.addWithCarry 255 255)) (taskId := some 2)
  |>.addTest "a small value" (do
      return assertEqual 100 (BrassReckoner.toSigned 100)) (taskId := some 3)
  |>.addTest "a large value" (do
      return assertEqual (-56) (BrassReckoner.toSigned 200)) (taskId := some 3)
  |>.addTest "the largest positive value" (do
      return assertEqual 127 (BrassReckoner.toSigned 127)) (taskId := some 3)
  |>.addTest "the smallest negative value" (do
      return assertEqual (-128) (BrassReckoner.toSigned 128)) (taskId := some 3)
  |>.addTest "minus one" (do
      return assertEqual (-1) (BrassReckoner.toSigned 255)) (taskId := some 3)
  |>.addTest "a typical drawer" (do
      return assertEqual ((4660 : UInt16)) (BrassReckoner.drawer 18 52)) (taskId := some 4)
  |>.addTest "the highest drawer" (do
      return assertEqual ((65535 : UInt16)) (BrassReckoner.drawer 255 255)) (taskId := some 4)
  |>.addTest "only a low byte" (do
      return assertEqual ((200 : UInt16)) (BrassReckoner.drawer 0 200)) (taskId := some 4)
  |>.addTest "only a high byte" (do
      return assertEqual ((512 : UInt16)) (BrassReckoner.drawer 2 0)) (taskId := some 4)
  |>.addTest "a few ticks" (do
      return assertEqual ((7 : UInt8)) (BrassReckoner.countdown 10 3)) (taskId := some 5)
  |>.addTest "the dial wraps around" (do
      return assertEqual ((253 : UInt8)) (BrassReckoner.countdown 2 5)) (taskId := some 5)
  |>.addTest "a full turn" (do
      return assertEqual ((0 : UInt8)) (BrassReckoner.countdown 0 256)) (taskId := some 5)
  |>.addTest "more ticks than a full turn" (do
      return assertEqual ((56 : UInt8)) (BrassReckoner.countdown 100 300)) (taskId := some 5)
  |>.addTest "no ticks" (do
      return assertEqual ((9 : UInt8)) (BrassReckoner.countdown 9 0)) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [brassReckonerTests]
