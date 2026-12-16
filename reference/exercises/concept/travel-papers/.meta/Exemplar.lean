namespace TravelPapers

def displayName (first last : String) : String :=
  first.capitalize ++ " " ++ last.toUpper

def tradeLabel (trade : String) : String :=
  if trade.isEmpty then "TRAVELER" else trade.toUpper

def passLine (first last trade : String) (number : Nat) : String :=
  s!"#{number} {displayName first last} - {tradeLabel trade}"

def fitsOnSeal (first last trade : String) (number : Nat) : Bool :=
  (passLine first last trade number).length <= 30

end TravelPapers
