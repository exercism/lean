namespace TwoWitnesses

def isCredible (wasAtGate sawClearly : Bool) : Bool :=
  wasAtGate && sawClearly

def worthAsking (knewIlva livesNearby : Bool) : Bool :=
  knewIlva || livesNearby

def leftAlone (hadCompany : Bool) : Bool :=
  !hadCompany

def accountsAgree (firstAnswer secondAnswer : Bool) : Bool :=
  firstAnswer == secondAnswer

def onlyOneSawHer (lamplighterSaw fishmongerSaw : Bool) : Bool :=
  lamplighterSaw ^^ fishmongerSaw

end TwoWitnesses
