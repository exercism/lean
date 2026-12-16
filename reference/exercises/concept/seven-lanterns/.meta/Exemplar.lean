namespace SevenLanterns

def lanternNames : Vector String 7 :=
  #v["Dawn", "Tide", "Ember", "Stone", "Wind", "Dusk", "Star"]

def lanternName (lantern : Fin 7) : String :=
  lanternNames[lantern]

def nextLantern (lantern : Fin 7) : Fin 7 :=
  lantern + 1

def addOffering (ring : Vector (List String) 7) (lantern : Fin 7) (offering : String) : Vector (List String) 7 :=
  ring.set lantern (ring[lantern] ++ [offering])

def toLantern (n : Nat) : Option (Fin 7) :=
  if h : n < 7 then some ⟨n, h⟩ else none

end SevenLanterns
