import LeanTest
import LogParser

open LeanTest

def logParserTests : TestSuite :=
  (TestSuite.empty "LogParser")
  |>.addTest "an error" (do
      return assertEqual "ERROR" (LogParser.level "ERROR: disk full 28")) (taskId := some 1)
  |>.addTest "spaces and lower case" (do
      return assertEqual "WARNING" (LogParser.level "  warning : low memory")) (taskId := some 1)
  |>.addTest "mixed case" (do
      return assertEqual "INFO" (LogParser.level "Info:ok")) (taskId := some 1)
  |>.addTest "a colon in the message" (do
      return assertEqual "DEBUG" (LogParser.level "debug: at 10:15")) (taskId := some 1)
  |>.addTest "the message of an error" (do
      return assertEqual "disk full 28" (LogParser.message "ERROR: disk full 28")) (taskId := some 2)
  |>.addTest "the message keeps its colons" (do
      return assertEqual "started at 12:30" (LogParser.message "info:  started at 12:30 ")) (taskId := some 2)
  |>.addTest "no space after the colon" (do
      return assertEqual "ok" (LogParser.message "Info:ok")) (taskId := some 2)
  |>.addTest "an empty message" (do
      return assertEqual "" (LogParser.message "WARNING:   ")) (taskId := some 2)
  |>.addTest "a code" (do
      return assertEqual (some 28) (LogParser.errorCode "ERROR: disk full 28")) (taskId := some 3)
  |>.addTest "no code" (do
      return assertEqual ((none : Option Nat)) (LogParser.errorCode "INFO: all good")) (taskId := some 3)
  |>.addTest "a number that is not at the end" (do
      return assertEqual ((none : Option Nat)) (LogParser.errorCode "ERROR: 3 disks failed")) (taskId := some 3)
  |>.addTest "a code and extra spaces" (do
      return assertEqual (some 504) (LogParser.errorCode "error :  timeout 504  ")) (taskId := some 3)
  |>.addTest "no code in an empty message" (do
      return assertEqual ((none : Option Nat)) (LogParser.errorCode "WARNING:")) (taskId := some 3)
  |>.addTest "reformatting an error" (do
      return assertEqual "disk full 28 (error)" (LogParser.reformat "ERROR: disk full 28")) (taskId := some 4)
  |>.addTest "a messy warning" (do
      return assertEqual "low memory (warning)" (LogParser.reformat " Warning :low memory  ")) (taskId := some 4)
  |>.addTest "reformatting a message with a colon" (do
      return assertEqual "started at 12:30 (info)" (LogParser.reformat "INFO: started at 12:30")) (taskId := some 4)
  |>.addTest "hiding a code" (do
      return assertEqual "ERROR: disk full ##" (LogParser.hideNumbers "ERROR: disk full 28")) (taskId := some 5)
  |>.addTest "no digits" (do
      return assertEqual "INFO: all good" (LogParser.hideNumbers "INFO: all good")) (taskId := some 5)
  |>.addTest "a time" (do
      return assertEqual "INFO: started at ##:##" (LogParser.hideNumbers "INFO: started at 12:30")) (taskId := some 5)

def main : IO UInt32 := do
  runTestSuitesWithExitCode [logParserTests]
