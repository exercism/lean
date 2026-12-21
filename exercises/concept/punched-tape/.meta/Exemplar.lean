namespace PunchedTape

def checksum (tape : ByteArray) : UInt8 :=
  tape.foldl (· + ·) 0

def readNumber (tape : ByteArray) (position : Nat) : Option UInt16 :=
  match tape[position]?, tape[position + 1]? with
  | some high, some low => some ((high.toUInt16 <<< 8) ||| low.toUInt16)
  | _, _ => none

def punch (text : String) : ByteArray :=
  let rows := text.toUTF8
  let size := rows.size.toUInt16
  let number := (ByteArray.empty.push (size >>> 8).toUInt8).push size.toUInt8
  (number ++ rows).push (checksum rows)

def readStrip (tape : ByteArray) (position : Nat) : Option (String × Nat) :=
  match readNumber tape position with
  | none => none
  | some size =>
    let start := position + 2
    let stop := start + size.toNat
    match tape[stop]? with
    | none => none
    | some sum =>
      let rows := tape.extract start stop
      if checksum rows != sum then
        none
      else
        match String.fromUTF8? rows with
        | none => none
        | some text => some (text, stop + 1)

def readTape (tape : ByteArray) : List String := Id.run do
  let mut texts := #[]
  let mut position := 0
  let mut reading := true
  while reading do
    match readStrip tape position with
    | none => reading := false
    | some (text, next) =>
      texts := texts.push text
      position := next
  return texts.toList

end PunchedTape
