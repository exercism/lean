namespace FadedInscriptions

structure Shelf (α : Type) where
  label : String
  items : List α
  deriving Repr, BEq

inductive Reading (α : Type) where
  | clear (value : α)
  | faded (value : α) (doubt : String)
  | lost
  deriving Repr, BEq

instance : Functor Shelf where
  map f shelf := { label := shelf.label, items := shelf.items.map f }

instance : Functor Reading where
  map f
    | .clear value => .clear (f value)
    | .faded value doubt => .faded (f value) doubt
    | .lost => .lost

def fairCopy [Functor f] (texts : f String) : f String :=
  (fun text => text.capitalize ++ ".") <$> texts

def withShelfMark (shelf : Shelf α) : Shelf (String × α) :=
  (fun item => (shelf.label, item)) <$> shelf

def runeCounts (shelf : Shelf (Reading String)) : Shelf (Reading Nat) :=
  (String.length <$> ·) <$> shelf

end FadedInscriptions
