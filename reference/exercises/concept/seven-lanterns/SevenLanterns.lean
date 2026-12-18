namespace SevenLanterns

/-- Returns the name of `lantern`. -/
def lanternName (lantern : Fin 7) : String :=
  sorry --remove this line and implement the function

/-- Returns the lantern after `lantern` in the ring. -/
def nextLantern (lantern : Fin 7) : Fin 7 :=
  sorry --remove this line and implement the function

/-- Returns the ring with an offering added.
   Arguments:
   1. `ring`: the offerings at each lantern
   2. `lantern`: the lantern
   3. `offering`: the offering to add
-/
def addOffering (ring : Vector (List String) 7) (lantern : Fin 7) (offering : String) : Vector (List String) 7 :=
  sorry --remove this line and implement the function

/-- Returns the lantern with number `n`, if there is such a lantern. -/
def toLantern (n : Nat) : Option (Fin 7) :=
  sorry --remove this line and implement the function

end SevenLanterns
