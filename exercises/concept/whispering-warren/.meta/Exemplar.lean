namespace WhisperingWarren

mutual
  inductive Chamber where
    | mk (name : String) (exits : List Passage)
  inductive Passage where
    | mk (paces : Nat) (leadsTo : Chamber)
end

mutual
  def call : Nat → List String
    | 0 => []
    | n + 1 => "Ho!" :: echo n
  def echo : Nat → List String
    | 0 => []
    | n + 1 => "ho" :: call n
end

mutual
  def chamberCount : Chamber → Nat
    | .mk _ exits => 1 + (exits.map chambersBehind).sum
  def chambersBehind : Passage → Nat
    | .mk _ chamber => chamberCount chamber
end

mutual
  def farthest : Chamber → Nat
    | .mk _ exits => (exits.map farthestThrough).foldl max 0
  def farthestThrough : Passage → Nat
    | .mk paces chamber => paces + farthest chamber
end

mutual
  def deadEnds : Chamber → List String
    | .mk name [] => [name]
    | .mk _ exits => exits.flatMap deadEndsBehind
  def deadEndsBehind : Passage → List String
    | .mk _ chamber => deadEnds chamber
end

end WhisperingWarren
