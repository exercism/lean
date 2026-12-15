import LeanTest
import CharacterSheet

open LeanTest

def characterSheetTests : TestSuite :=
  (TestSuite.empty "CharacterSheet")
  |>.addTest "a character built from its name" (do
      return assertEqual (CharacterSheet.Character.mk "Ada" 1 100 0) (({ name := "Ada" } : CharacterSheet.Character))) (taskId := some 1)
  |>.addTest "a new character has default values" (do
      return assertEqual ({ name := "Ana", level := 1, health := 100, gold := 0 } : CharacterSheet.Character) (CharacterSheet.newCharacter "Ana")) (taskId := some 2)
  |>.addTest "a new character keeps its name" (do
      return assertEqual ({ name := "Borin", level := 1, health := 100, gold := 0 } : CharacterSheet.Character) (CharacterSheet.newCharacter "Borin")) (taskId := some 2)
  |>.addTest "a small hit" (do
      return assertEqual ({ name := "Ana", level := 1, health := 70, gold := 0 } : CharacterSheet.Character) (CharacterSheet.takeDamage ({ name := "Ana" } : CharacterSheet.Character) 30)) (taskId := some 3)
  |>.addTest "a hit bigger than the health" (do
      return assertEqual ({ name := "Ana", level := 1, health := 0, gold := 0 } : CharacterSheet.Character) (CharacterSheet.takeDamage ({ name := "Ana", health := 40 } : CharacterSheet.Character) 150)) (taskId := some 3)
  |>.addTest "other fields are unchanged" (do
      return assertEqual ({ name := "Borin", level := 4, health := 100, gold := 33 } : CharacterSheet.Character) (CharacterSheet.takeDamage ({ name := "Borin", level := 4, health := 120, gold := 33 } : CharacterSheet.Character) 20)) (taskId := some 3)
  |>.addTest "from level 1 to level 2" (do
      return assertEqual ({ name := "Ana", level := 2, health := 110, gold := 0 } : CharacterSheet.Character) (CharacterSheet.levelUp ({ name := "Ana" } : CharacterSheet.Character))) (taskId := some 4)
  |>.addTest "leveling up heals a wounded character" (do
      return assertEqual ({ name := "Borin", level := 4, health := 130, gold := 7 } : CharacterSheet.Character) (CharacterSheet.levelUp ({ name := "Borin", level := 3, health := 12, gold := 7 } : CharacterSheet.Character))) (taskId := some 4)
  |>.addTest "a potion heals 25" (do
      return assertEqual ({ name := "Ana", level := 1, health := 75, gold := 5 } : CharacterSheet.Character) (CharacterSheet.buyPotion ({ name := "Ana", health := 50, gold := 15 } : CharacterSheet.Character))) (taskId := some 5)
  |>.addTest "a potion does not heal above the highest health" (do
      return assertEqual ({ name := "Ana", level := 1, health := 100, gold := 5 } : CharacterSheet.Character) (CharacterSheet.buyPotion ({ name := "Ana", health := 90, gold := 15 } : CharacterSheet.Character))) (taskId := some 5)
  |>.addTest "not enough gold" (do
      return assertEqual ({ name := "Ana", level := 1, health := 50, gold := 5 } : CharacterSheet.Character) (CharacterSheet.buyPotion ({ name := "Ana", health := 50, gold := 5 } : CharacterSheet.Character))) (taskId := some 5)
  |>.addTest "exactly enough gold" (do
      return assertEqual ({ name := "Borin", level := 3, health := 35, gold := 0 } : CharacterSheet.Character) (CharacterSheet.buyPotion ({ name := "Borin", level := 3, health := 10, gold := 10 } : CharacterSheet.Character))) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [characterSheetTests]
