namespace BadgeMaker

def displayName (first last : String) : String :=
  first.capitalize ++ " " ++ last.toUpper

def roleLabel (role : String) : String :=
  if role.isEmpty then "ATTENDEE" else role.toUpper

def badgeLine (first last role : String) (number : Nat) : String :=
  s!"#{number} {displayName first last} - {roleLabel role}"

def fitsOnBadge (first last role : String) (number : Nat) : Bool :=
  (badgeLine first last role number).length <= 30

end BadgeMaker
