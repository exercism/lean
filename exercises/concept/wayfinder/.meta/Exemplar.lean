namespace Wayfinder

inductive Way (α : Type) where
  | clear (value : α)
  | blocked (reasons : List String)
  deriving Repr, BEq

instance : Monad Way where
  pure value := .clear value
  bind way next :=
    match way with
    | .clear value => next value
    | .blocked reasons => .blocked reasons

/-- The winding stair, whose lowest `water` steps are under water. -/
def stair (water : Nat) : Way String :=
  if water > 12 then .blocked [s!"the stair is {water} steps under water"] else .clear "stair"

/-- The ladder in the air shaft, for a party that carries `load` stone. -/
def ladder (load : Nat) : Way String :=
  if load > 150 then .blocked [s!"the ladder will not hold {load} stone"] else .clear "ladder"

/-- The ore chute, for a party that has `rope` fathoms of rope. -/
def chute (rope : Nat) : Way String :=
  if rope < 40 then .blocked [s!"the chute takes more than {rope} fathoms of rope"] else .clear "chute"

def tally (mark : String) : Option Nat := do
  guard (!mark.isEmpty)
  guard (mark.all (· == '|'))
  return mark.length

def readMark (names : List (String × Nat)) (mark : String) : Option Nat :=
  mark.toNat? <|> tally mark <|> Prod.snd <$> names.find? (·.fst == mark)

instance : Alternative Way where
  failure := .blocked []
  orElse first second :=
    match first with
    | .clear value => .clear value
    | .blocked reasons =>
      match second () with
      | .clear value => .clear value
      | .blocked more => .blocked (reasons ++ more)

def wayDown (water load rope : Nat) : Way String :=
  (fun way => s!"take the {way}") <$> (stair water <|> ladder load <|> chute rope)

def firstOf {f : Type → Type} [Alternative f] {α : Type} : List (f α) → f α
  | [] => failure
  | first :: rest => first <|> firstOf rest

end Wayfinder
