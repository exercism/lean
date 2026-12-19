import Lean.Data.Json

open Lean

namespace Helper

def exceptEquality : String :=
s!"instance \{α β} [BEq α] [BEq β] : BEq (Except α β)  where
  beq
    | .ok a, .ok b => a == b
    | .error e1, .error e2 => e1 == e2
    | _, _ => false"

def concatAsserts : String :=
s!"instance : HAppend AssertionResult AssertionResult AssertionResult where
    hAppend
        | .success, .success => .success
        | .failure msg, _    => .failure msg
        | _, .failure msg    => .failure msg"

def indent : String := "      "

def toCamel (string : String) : String :=
  (string.splitOn " ").map String.capitalize
    |> String.join
    |> String.decapitalize

def toLiteral (string : String) : String :=
  string.toList.filter (·!='"') |> String.ofList

def getOk {α β} (except : Except α β) [Inhabited β] : β := except.toOption |> (·.get!)

def intLiteral (n : Int) : String :=
  if n < 0 then s!"({n})"
  else s!"{n}"

def errorToOption (expected : Json) : Option String :=
  match expected.getObjVal? "error" with
  | .ok _    => none
  | .error _ =>
      match expected.getInt? with
      | .error _ => some s!"{expected}"
      | .ok n => intLiteral n

def toExcept (expected : Json) : Except String Json :=
  match expected.getObjVal? "error" with
  | .error _ => .ok expected
  | .ok msg  => .error msg.compress

def exceptToString {α β} [ToString α] [ToString β] (except : Except α β) : String :=
  match except with
  | .ok value => s!"(.ok {value})"
  | .error msg => s!"(.error {msg})"

def getKeyValues (json : Json) : List (String × String) :=
  getOk json.getObj? |>.toList |>.map (λ (a, b) => (a, b.compress))

def insertAllInputs (input : Json) : String :=
  let values := getKeyValues input
  values.map (fun (_,val) => s!"{val}") |> (String.intercalate " " .)

def toFloat (value : Json) : Float :=
  value.getNum? |> (getOk .) |> (·.toFloat)

def getFunName (property : Json) : String :=
  toLiteral property.compress

def toStruct (string : String) : String :=
  string.replace "[" "⟨" |> (·.replace "]" "⟩")

def serializeContent
  (json : Json)
  (serializer : Json → String)
    : List String :=
  json.getArr?
      |> getOk
      |>.map serializer
      |>.toList

def serializeList
  (json : Json)
  (serializer : Json → String := fun j => s!"{j}")
  (separator : String := s!",\n{indent}  ")
    : String :=
    let contents := serializeContent json serializer
    match contents with
    | []  => "[]"
    | xs  =>
      let joined := String.intercalate separator xs
      s!"[\n{indent}  {joined}\n{indent}]"

def serializeObjectAsList
  (json : Json)
  (serializer : String → Json → String := fun k v => s!"[{k}, {v}]")
  (separator : String := s!",\n{indent}  ")
    : String :=
    let joined := getOk json.getObj?
      |>.toList
      |>.map (Function.uncurry serializer)
      |> String.intercalate separator
    s!"[\n{indent}  {joined}\n{indent}]"

/-- Renders a JSON value from a concept exercise's `extra.json` as a Lean expression.
Objects of the form `{"lean": "<expression>"}` are inserted in parentheses,
and objects of the form `{"raw": "<code>"}` are inserted as they are (for example a named argument).
Negative numbers get parentheses, so they can be passed as arguments.
Arrays become list literals, and every other value keeps its JSON form. -/
partial def toLeanExpr (json : Json) : String :=
  match json with
  | .arr elems => "[" ++ ", ".intercalate (elems.toList.map toLeanExpr) ++ "]"
  | .obj kvs =>
    match kvs.get? "lean" with
    | some (.str expr) => s!"({expr})"
    | _ =>
      match kvs.get? "raw" with
      | some (.str code) => code
      | _ => json.compress
  | .num n => if n < 0 then s!"({json.compress})" else json.compress
  | _ => json.compress

/-- Renders the call of a concept exercise's test case.
`argOrder` lists, for each property, the keys of `input` in the order of the function's parameters.
Keys missing from `input` are left out, so that a test can rely on default arguments.
A case with a `call` string uses that expression instead, for tests of instances or of standard functions. -/
def conceptCall (exercise : String) (case : Std.TreeMap.Raw String Json) (argOrder : String → List String) : String :=
  match case.get? "call" with
  | some (.str call) => s!"({call})"
  | _ =>
  let property := getFunName (case.get! "property")
  let input := case.getD "input" (Json.mkObj [])
  let args := argOrder property |>.filterMap (fun key => (input.getObjVal? key).toOption.map toLeanExpr)
  match args with
  | [] => s!"{exercise}.{property}"
  | _ => s!"({exercise}.{property} {" ".intercalate args})"

/-- Renders the optional `taskId` argument of a test case. -/
def taskArg (case : Std.TreeMap.Raw String Json) : String :=
  match case.get? "task" with
  | some task => s!" (taskId := some {task})"
  | none => ""

/-- Renders a test case that compares the result of a call with the expected value. -/
def conceptTestCase (exercise : String) (case : Std.TreeMap.Raw String Json) (argOrder : String → List String) : String :=
  let description := (case.get! "description").compress
  let expected := toLeanExpr (case.get! "expected")
  s!"
  |>.addTest {description} (do
      return assertEqual {expected} {conceptCall exercise case argOrder}){taskArg case}"

/-- Renders the start of a concept exercise's test file. -/
def conceptIntro (exercise : String) : String := s!"import LeanTest
import {exercise}

open LeanTest

def {exercise.decapitalize}Tests : TestSuite :=
  (TestSuite.empty \"{exercise}\")"

/-- Renders the start of a concept exercise's test file, with extra declarations before the test suite,
such as a `BEq` instance that the tests need. -/
def conceptIntroWith (exercise prelude : String) : String := s!"import LeanTest
import {exercise}

open LeanTest

{prelude}
def {exercise.decapitalize}Tests : TestSuite :=
  (TestSuite.empty \"{exercise}\")"

/-- Renders the end of a concept exercise's test file. -/
def conceptEnd (exercise : String) : String :=
  s!"

def main : IO UInt32 := do
  runTestSuitesWithExitCode [{exercise.decapitalize}Tests]
"

end Helper
