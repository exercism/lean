namespace SpellBook

macro "twice!" s:term:max : term => `($s ++ $s)

syntax "chant[" term,* "]" : term

macro_rules
  | `(chant[]) => `("")
  | `(chant[$s]) => `($s ++ "!")
  | `(chant[$s, $rest,*]) => `($s ++ "! " ++ chant[$rest,*])

syntax "repeat!" num term:max : term

macro_rules
  | `(repeat! $n $s) => do
    let k := n.getNat
    if k == 0 then `("")
    else if k > 5 then Lean.Macro.throwError "too much magic"
    else `($s ++ repeat! $(Lean.Syntax.mkNumLit (toString (k - 1))) $s)

macro "unless! " c:term " then " a:term " else " b:term : term =>
  `(if $c then $b else $a)

end SpellBook
