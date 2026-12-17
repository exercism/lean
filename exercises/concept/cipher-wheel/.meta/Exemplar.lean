namespace CipherWheel

def alphabetIndex (letter : Char) : Nat :=
  letter.toLower.toNat - 'a'.toNat

def letterAt (position : Nat) : Char :=
  Char.ofNat ('a'.toNat + position % 26)

def shiftLetter (letter : Char) (steps : Nat) : Char :=
  letterAt (alphabetIndex letter + steps)

def encode (char : Char) (steps : Nat) : Char :=
  if char.isUpper then (shiftLetter char steps).toUpper
  else if char.isLower then shiftLetter char steps
  else char

end CipherWheel
