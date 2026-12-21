import LeanTest
import PunchedTape

open LeanTest

def punchedTapeTests : TestSuite :=
  (TestSuite.empty "PunchedTape")
  |>.addTest "a short tape" (do
      return assertEqual ((210 : UInt8)) (PunchedTape.checksum (ByteArray.mk #[72, 105, 33]))) (taskId := some 1)
  |>.addTest "an empty tape" (do
      return assertEqual ((0 : UInt8)) (PunchedTape.checksum ByteArray.empty)) (taskId := some 1)
  |>.addTest "a sum that passes 255" (do
      return assertEqual ((44 : UInt8)) (PunchedTape.checksum (ByteArray.mk #[200, 100]))) (taskId := some 1)
  |>.addTest "a sum that passes 255 several times" (do
      return assertEqual ((252 : UInt8)) (PunchedTape.checksum (ByteArray.mk #[255, 255, 255, 255, 255, 250, 7]))) (taskId := some 1)
  |>.addTest "a tape with one row" (do
      return assertEqual ((9 : UInt8)) (PunchedTape.checksum (ByteArray.mk #[9]))) (taskId := some 1)
  |>.addTest "a number at the start" (do
      return assertEqual (some (300 : UInt16)) (PunchedTape.readNumber (ByteArray.mk #[1, 44, 7]) 0)) (taskId := some 2)
  |>.addTest "a number in the middle" (do
      return assertEqual (some (300 : UInt16)) (PunchedTape.readNumber (ByteArray.mk #[9, 1, 44, 7]) 1)) (taskId := some 2)
  |>.addTest "a number below 256" (do
      return assertEqual (some (200 : UInt16)) (PunchedTape.readNumber (ByteArray.mk #[0, 200]) 0)) (taskId := some 2)
  |>.addTest "the largest number" (do
      return assertEqual (some (65535 : UInt16)) (PunchedTape.readNumber (ByteArray.mk #[255, 255]) 0)) (taskId := some 2)
  |>.addTest "the high byte comes first" (do
      return assertEqual (some (0x1234 : UInt16)) (PunchedTape.readNumber (ByteArray.mk #[18, 52]) 0)) (taskId := some 2)
  |>.addTest "a number that is cut off" (do
      return assertEqual ((none : Option UInt16)) (PunchedTape.readNumber (ByteArray.mk #[9, 1, 44]) 2)) (taskId := some 2)
  |>.addTest "a position after the tape" (do
      return assertEqual ((none : Option UInt16)) (PunchedTape.readNumber (ByteArray.mk #[9, 1, 44]) 5)) (taskId := some 2)
  |>.addTest "an empty tape has no number" (do
      return assertEqual ((none : Option UInt16)) (PunchedTape.readNumber ByteArray.empty 0)) (taskId := some 2)
  |>.addTest "a short text" (do
      return assertEqual ((#[0, 3, 72, 105, 33, 210] : Array UInt8)) ((PunchedTape.punch "Hi!").data)) (taskId := some 3)
  |>.addTest "an empty text" (do
      return assertEqual ((#[0, 0, 0] : Array UInt8)) ((PunchedTape.punch "").data)) (taskId := some 3)
  |>.addTest "a text with an accent" (do
      return assertEqual ((#[0, 3, 110, 195, 169, 218] : Array UInt8)) ((PunchedTape.punch "né").data)) (taskId := some 3)
  |>.addTest "a checksum that passes 255" (do
      return assertEqual ((#[0, 5, 119, 104, 101, 101, 108, 21] : Array UInt8)) ((PunchedTape.punch "wheel").data)) (taskId := some 3)
  |>.addTest "a text of 300 bytes" (do
      return assertEqual ((#[1, 44, 97, 97] : Array UInt8)) ((PunchedTape.punch (String.ofList (List.replicate 300 'a'))).extract 0 4 |>.data)) (taskId := some 3)
  |>.addTest "the end of a text of 300 bytes" (do
      return assertEqual ((#[97, 97, 172] : Array UInt8)) ((PunchedTape.punch (String.ofList (List.replicate 300 'a'))).extract 300 303 |>.data)) (taskId := some 3)
  |>.addTest "the size of a strip" (do
      return assertEqual 18 ((PunchedTape.punch "the third wheel").size)) (taskId := some 3)
  |>.addTest "a strip at the start" (do
      return assertEqual (some ("Hi!", 6)) (PunchedTape.readStrip (ByteArray.mk #[0, 3, 72, 105, 33, 210]) 0)) (taskId := some 4)
  |>.addTest "a strip after another row" (do
      return assertEqual (some ("no", 6)) (PunchedTape.readStrip (ByteArray.mk #[7, 0, 2, 110, 111, 221, 7]) 1)) (taskId := some 4)
  |>.addTest "a strip with an empty text" (do
      return assertEqual (some ("", 3)) (PunchedTape.readStrip (ByteArray.mk #[0, 0, 0, 5]) 0)) (taskId := some 4)
  |>.addTest "a strip with an accent" (do
      return assertEqual (some ("né", 6)) (PunchedTape.readStrip (ByteArray.mk #[0, 3, 110, 195, 169, 218]) 0)) (taskId := some 4)
  |>.addTest "a wrong checksum" (do
      return assertEqual ((none : Option (String × Nat))) (PunchedTape.readStrip (ByteArray.mk #[0, 3, 72, 105, 33, 211]) 0)) (taskId := some 4)
  |>.addTest "a strip without its checksum" (do
      return assertEqual ((none : Option (String × Nat))) (PunchedTape.readStrip (ByteArray.mk #[0, 3, 72, 105, 33]) 0)) (taskId := some 4)
  |>.addTest "a strip that is cut off in the text" (do
      return assertEqual ((none : Option (String × Nat))) (PunchedTape.readStrip (ByteArray.mk #[0, 9, 72, 105]) 0)) (taskId := some 4)
  |>.addTest "a strip that is cut off in the number" (do
      return assertEqual ((none : Option (String × Nat))) (PunchedTape.readStrip (ByteArray.mk #[0]) 0)) (taskId := some 4)
  |>.addTest "bytes that are not a text" (do
      return assertEqual ((none : Option (String × Nat))) (PunchedTape.readStrip (ByteArray.mk #[0, 2, 110, 195, 49]) 0)) (taskId := some 4)
  |>.addTest "a position at the end of the tape" (do
      return assertEqual ((none : Option (String × Nat))) (PunchedTape.readStrip (ByteArray.mk #[0, 3, 72, 105, 33, 210]) 6)) (taskId := some 4)
  |>.addTest "a strip of 300 bytes" (do
      return assertEqual (some (300, 303)) ((PunchedTape.readStrip (ByteArray.mk #[1, 44] ++ ByteArray.mk (Array.replicate 300 97) ++ ByteArray.mk #[172]) 0).map (fun (text, next) => (text.length, next)))) (taskId := some 4)
  |>.addTest "two strips" (do
      return assertEqual (["oil", "the third wheel"]) (PunchedTape.readTape (ByteArray.mk #[0, 3, 111, 105, 108, 68, 0, 15, 116, 104, 101, 32, 116, 104, 105, 114, 100, 32, 119, 104, 101, 101, 108, 177]))) (taskId := some 5)
  |>.addTest "an empty tape has no strips" (do
      return assertEqual (([] : List String)) (PunchedTape.readTape ByteArray.empty)) (taskId := some 5)
  |>.addTest "one strip" (do
      return assertEqual (["grease"]) (PunchedTape.readTape (ByteArray.mk #[0, 6, 103, 114, 101, 97, 115, 101, 119]))) (taskId := some 5)
  |>.addTest "a tape that ends in a torn strip" (do
      return assertEqual (["oil"]) (PunchedTape.readTape (ByteArray.mk #[0, 3, 111, 105, 108, 68, 0, 9, 1]))) (taskId := some 5)
  |>.addTest "a strip with a wrong checksum stops the reading" (do
      return assertEqual (["oil"]) (PunchedTape.readTape (ByteArray.mk #[0, 3, 111, 105, 108, 68, 0, 4, 115, 97, 110, 100, 169, 0, 5, 119, 104, 101, 101, 108, 21]))) (taskId := some 5)
  |>.addTest "a tape that starts with a bad strip" (do
      return assertEqual (([] : List String)) (PunchedTape.readTape (ByteArray.mk #[0, 4, 115, 97, 110, 100, 167, 0, 3, 111, 105, 108, 68]))) (taskId := some 5)
  |>.addTest "empty texts are strips too" (do
      return assertEqual (["", "dial", ""]) (PunchedTape.readTape (ByteArray.mk #[0, 0, 0, 0, 4, 100, 105, 97, 108, 154, 0, 0, 0]))) (taskId := some 5)
  |>.addTest "a tape that was punched" (do
      return assertEqual (["wind the spring", "né", ""]) (PunchedTape.readTape (PunchedTape.punch "wind the spring" ++ PunchedTape.punch "né" ++ PunchedTape.punch ""))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [punchedTapeTests]
