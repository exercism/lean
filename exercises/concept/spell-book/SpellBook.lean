namespace SpellBook

-- Declare the `twice!` macro here.

/-
The three macros below are placeholders: they let the tests of the spells you have written run
while the later spells are still unwritten.
Replace each one with your own declaration when you reach its task.
-/

macro "chant[" term,* "]" : term => `("an unwritten spell")

macro "repeat!" _n:num _s:term:max : term => `("an unwritten spell")

macro "unless! " term " then " term " else " term : term => `("an unwritten spell")

end SpellBook
