import Generator.SpellBookGenerator
import Generator.HieroglyphMathGenerator
import Generator.ClubBouncerGenerator
import Generator.WeeklyPlannerGenerator
import Generator.EquationEditorGenerator
import Generator.ArbitersDoorGenerator
import Generator.PixelPaletteGenerator
import Generator.RetroConsoleGenerator
import Generator.RobotFactoryGenerator
import Generator.TicketMachineGenerator
import Generator.FlightRecorderGenerator
import Generator.VaultDoorGenerator
import Generator.QuizMasterGenerator
import Generator.SignupFormGenerator
import Generator.CashMachineGenerator
import Generator.PocketMoneyGenerator
import Generator.VectorArcadeGenerator
import Generator.LibraryCatalogGenerator
import Generator.UniversalRemoteGenerator
import Generator.OrgChartGenerator
import Generator.StorageLockerGenerator
import Generator.RaceResultsGenerator
import Generator.ScoreBoardGenerator
import Generator.LogParserGenerator
import Generator.CinemaSeatsGenerator
import Generator.MarathonTrainingGenerator
import Generator.FarmersMarketGenerator
import Generator.CollatzExplorerGenerator
import Generator.PedometerGenerator
import Generator.FreightTrainGenerator
import Generator.GroceryListGenerator
import Generator.DungeonDelverGenerator
import Generator.RobotVacuumGenerator
import Generator.GardenPlotsGenerator
import Generator.CharacterSheetGenerator
import Generator.TrafficLightsGenerator
import Generator.StarChartGenerator
import Generator.VendingMachineGenerator
import Generator.LensGrinderGenerator
import Generator.PotionBrewerGenerator
import Generator.SleepingGriffinGenerator
import Generator.SteamLaunchGenerator
import Generator.ExpeditionRationsGenerator
import Generator.TravelPapersGenerator
import Generator.CipherWheelGenerator
import Generator.FerryTollGenerator
import Generator.MountainHikeGenerator
import Generator.CartographersLedgerGenerator
import Generator.DotDslGenerator
import Generator.ResistorColorTrioGenerator
import Generator.AssembleGenerator
import Generator.AlphameticsGenerator
import Generator.PascalsTriangleGenerator
import Generator.ResistorColorDuoGenerator
import Generator.VariableLengthQuantityGenerator
import Generator.ReverseListGenerator
import Generator.ResistorColorGenerator
import Generator.StrainGenerator
import Generator.NucleotideCountGenerator
import Generator.HangmanGenerator
import Generator.QueenAttackGenerator
import Generator.CustomSetGenerator
import Generator.WordCountGenerator
import Generator.SgfParsingGenerator
import Generator.DndCharacterGenerator
import Generator.BankAccountGenerator
import Generator.LinkedListGenerator
import Generator.BinarySearchTreeGenerator
import Generator.BookStoreGenerator
import Generator.DominoesGenerator
import Generator.HighScoresGenerator
import Generator.IsogramGenerator
import Generator.PangramGenerator
import Generator.ScrabbleScoreGenerator
import Generator.SquareRootGenerator
import Generator.SumOfMultiplesGenerator
import Generator.SublistGenerator
import Generator.AffineCipherGenerator
import Generator.DartsGenerator
import Generator.HelloWorldGenerator
import Generator.MeetupGenerator
import Generator.NthPrimeGenerator
import Generator.RelativeDistanceGenerator
import Generator.HouseGenerator
import Generator.TwelveDaysGenerator
import Generator.TwoBucketGenerator
import Generator.SecretHandshakeGenerator
import Generator.RationalNumbersGenerator
import Generator.GigasecondGenerator
import Generator.CamiciaGenerator
import Generator.ChangeGenerator
import Generator.HammingGenerator
import Generator.KindergartenGardenGenerator
import Generator.LineUpGenerator
import Generator.TwoFerGenerator
import Generator.YachtGenerator
import Generator.DifferenceOfSquaresGenerator
import Generator.KnapsackGenerator
import Generator.PalindromeProductsGenerator
import Generator.EliudsEggsGenerator
import Generator.EtlGenerator
import Generator.ClockGenerator
import Generator.CollatzConjectureGenerator
import Generator.DiamondGenerator
import Generator.RaindropsGenerator
import Generator.RnaTranscriptionGenerator
import Generator.RunLengthEncodingGenerator
import Generator.TransposeGenerator
import Generator.GameOfLifeGenerator
import Generator.LargestSeriesProductGenerator
import Generator.MatrixGenerator
import Generator.WordyGenerator
import Generator.ZebraPuzzleGenerator
import Generator.ParallelLetterFrequencyGenerator
import Generator.ComplexNumbersGenerator
import Generator.AllergiesGenerator
import Generator.AtbashCipherGenerator
import Generator.RotationalCipherGenerator
import Generator.ProteinTranslationGenerator
import Generator.PerfectNumbersGenerator
import Generator.GrepGenerator
import Generator.RailFenceCipherGenerator
import Generator.RectanglesGenerator
import Generator.SeriesGenerator
import Generator.SpaceAgeGenerator
import Generator.PrimeFactorsGenerator
import Generator.AllYourBaseGenerator
import Generator.IsbnVerifierGenerator
import Generator.LuhnGenerator
import Generator.SayGenerator
import Generator.AcronymGenerator
import Generator.BinarySearchGenerator
import Generator.ConnectGenerator
import Generator.CryptoSquareGenerator
import Generator.PythagoreanTripletGenerator
import Generator.PhoneNumberGenerator
import Generator.RomanNumeralsGenerator
import Generator.SatelliteGenerator
import Generator.ArmstrongNumbersGenerator
import Generator.GrainsGenerator
import Generator.LeapGenerator
import Generator.FlattenArrayGenerator
import Generator.ForthGenerator
import Generator.TriangleGenerator
import Generator.AnagramGenerator
import Generator.BobGenerator
import Generator.MatchingBracketsGenerator
import Generator.ReverseStringGenerator
import Generator.TwoWitnessesGenerator

import Std
import Lean.Data.Json

namespace Generator

abbrev introGenerator := String -> String
abbrev testCaseGenerator := String -> Std.TreeMap.Raw String Lean.Json -> String
abbrev endBodyGenerator := String -> String

def dispatch : Std.HashMap String (introGenerator × testCaseGenerator × endBodyGenerator) :=
  Std.HashMap.ofList [
    ("SpellBook", (SpellBookGenerator.genIntro, SpellBookGenerator.genTestCase, SpellBookGenerator.genEnd)),
    ("HieroglyphMath", (HieroglyphMathGenerator.genIntro, HieroglyphMathGenerator.genTestCase, HieroglyphMathGenerator.genEnd)),
    ("ClubBouncer", (ClubBouncerGenerator.genIntro, ClubBouncerGenerator.genTestCase, ClubBouncerGenerator.genEnd)),
    ("WeeklyPlanner", (WeeklyPlannerGenerator.genIntro, WeeklyPlannerGenerator.genTestCase, WeeklyPlannerGenerator.genEnd)),
    ("EquationEditor", (EquationEditorGenerator.genIntro, EquationEditorGenerator.genTestCase, EquationEditorGenerator.genEnd)),
    ("ArbitersDoor", (ArbitersDoorGenerator.genIntro, ArbitersDoorGenerator.genTestCase, ArbitersDoorGenerator.genEnd)),
    ("PixelPalette", (PixelPaletteGenerator.genIntro, PixelPaletteGenerator.genTestCase, PixelPaletteGenerator.genEnd)),
    ("RetroConsole", (RetroConsoleGenerator.genIntro, RetroConsoleGenerator.genTestCase, RetroConsoleGenerator.genEnd)),
    ("RobotFactory", (RobotFactoryGenerator.genIntro, RobotFactoryGenerator.genTestCase, RobotFactoryGenerator.genEnd)),
    ("TicketMachine", (TicketMachineGenerator.genIntro, TicketMachineGenerator.genTestCase, TicketMachineGenerator.genEnd)),
    ("FlightRecorder", (FlightRecorderGenerator.genIntro, FlightRecorderGenerator.genTestCase, FlightRecorderGenerator.genEnd)),
    ("VaultDoor", (VaultDoorGenerator.genIntro, VaultDoorGenerator.genTestCase, VaultDoorGenerator.genEnd)),
    ("QuizMaster", (QuizMasterGenerator.genIntro, QuizMasterGenerator.genTestCase, QuizMasterGenerator.genEnd)),
    ("SignupForm", (SignupFormGenerator.genIntro, SignupFormGenerator.genTestCase, SignupFormGenerator.genEnd)),
    ("CashMachine", (CashMachineGenerator.genIntro, CashMachineGenerator.genTestCase, CashMachineGenerator.genEnd)),
    ("PocketMoney", (PocketMoneyGenerator.genIntro, PocketMoneyGenerator.genTestCase, PocketMoneyGenerator.genEnd)),
    ("VectorArcade", (VectorArcadeGenerator.genIntro, VectorArcadeGenerator.genTestCase, VectorArcadeGenerator.genEnd)),
    ("LibraryCatalog", (LibraryCatalogGenerator.genIntro, LibraryCatalogGenerator.genTestCase, LibraryCatalogGenerator.genEnd)),
    ("UniversalRemote", (UniversalRemoteGenerator.genIntro, UniversalRemoteGenerator.genTestCase, UniversalRemoteGenerator.genEnd)),
    ("OrgChart", (OrgChartGenerator.genIntro, OrgChartGenerator.genTestCase, OrgChartGenerator.genEnd)),
    ("StorageLocker", (StorageLockerGenerator.genIntro, StorageLockerGenerator.genTestCase, StorageLockerGenerator.genEnd)),
    ("RaceResults", (RaceResultsGenerator.genIntro, RaceResultsGenerator.genTestCase, RaceResultsGenerator.genEnd)),
    ("ScoreBoard", (ScoreBoardGenerator.genIntro, ScoreBoardGenerator.genTestCase, ScoreBoardGenerator.genEnd)),
    ("LogParser", (LogParserGenerator.genIntro, LogParserGenerator.genTestCase, LogParserGenerator.genEnd)),
    ("CinemaSeats", (CinemaSeatsGenerator.genIntro, CinemaSeatsGenerator.genTestCase, CinemaSeatsGenerator.genEnd)),
    ("MarathonTraining", (MarathonTrainingGenerator.genIntro, MarathonTrainingGenerator.genTestCase, MarathonTrainingGenerator.genEnd)),
    ("FarmersMarket", (FarmersMarketGenerator.genIntro, FarmersMarketGenerator.genTestCase, FarmersMarketGenerator.genEnd)),
    ("CollatzExplorer", (CollatzExplorerGenerator.genIntro, CollatzExplorerGenerator.genTestCase, CollatzExplorerGenerator.genEnd)),
    ("Pedometer", (PedometerGenerator.genIntro, PedometerGenerator.genTestCase, PedometerGenerator.genEnd)),
    ("FreightTrain", (FreightTrainGenerator.genIntro, FreightTrainGenerator.genTestCase, FreightTrainGenerator.genEnd)),
    ("GroceryList", (GroceryListGenerator.genIntro, GroceryListGenerator.genTestCase, GroceryListGenerator.genEnd)),
    ("DungeonDelver", (DungeonDelverGenerator.genIntro, DungeonDelverGenerator.genTestCase, DungeonDelverGenerator.genEnd)),
    ("RobotVacuum", (RobotVacuumGenerator.genIntro, RobotVacuumGenerator.genTestCase, RobotVacuumGenerator.genEnd)),
    ("GardenPlots", (GardenPlotsGenerator.genIntro, GardenPlotsGenerator.genTestCase, GardenPlotsGenerator.genEnd)),
    ("CharacterSheet", (CharacterSheetGenerator.genIntro, CharacterSheetGenerator.genTestCase, CharacterSheetGenerator.genEnd)),
    ("TrafficLights", (TrafficLightsGenerator.genIntro, TrafficLightsGenerator.genTestCase, TrafficLightsGenerator.genEnd)),
    ("StarChart", (StarChartGenerator.genIntro, StarChartGenerator.genTestCase, StarChartGenerator.genEnd)),
    ("VendingMachine", (VendingMachineGenerator.genIntro, VendingMachineGenerator.genTestCase, VendingMachineGenerator.genEnd)),
    ("LensGrinder", (LensGrinderGenerator.genIntro, LensGrinderGenerator.genTestCase, LensGrinderGenerator.genEnd)),
    ("PotionBrewer", (PotionBrewerGenerator.genIntro, PotionBrewerGenerator.genTestCase, PotionBrewerGenerator.genEnd)),
    ("SleepingGriffin", (SleepingGriffinGenerator.genIntro, SleepingGriffinGenerator.genTestCase, SleepingGriffinGenerator.genEnd)),
    ("SteamLaunch", (SteamLaunchGenerator.genIntro, SteamLaunchGenerator.genTestCase, SteamLaunchGenerator.genEnd)),
    ("ExpeditionRations", (ExpeditionRationsGenerator.genIntro, ExpeditionRationsGenerator.genTestCase, ExpeditionRationsGenerator.genEnd)),
    ("TravelPapers", (TravelPapersGenerator.genIntro, TravelPapersGenerator.genTestCase, TravelPapersGenerator.genEnd)),
    ("CipherWheel", (CipherWheelGenerator.genIntro, CipherWheelGenerator.genTestCase, CipherWheelGenerator.genEnd)),
    ("FerryToll", (FerryTollGenerator.genIntro, FerryTollGenerator.genTestCase, FerryTollGenerator.genEnd)),
    ("TwoWitnesses", (TwoWitnessesGenerator.genIntro, TwoWitnessesGenerator.genTestCase, TwoWitnessesGenerator.genEnd)),
    ("MountainHike", (MountainHikeGenerator.genIntro, MountainHikeGenerator.genTestCase, MountainHikeGenerator.genEnd)),
    ("CartographersLedger", (CartographersLedgerGenerator.genIntro, CartographersLedgerGenerator.genTestCase, CartographersLedgerGenerator.genEnd)),
    ("DotDsl", (DotDslGenerator.genIntro, DotDslGenerator.genTestCase, DotDslGenerator.genEnd)),
    ("ResistorColorTrio", (ResistorColorTrioGenerator.genIntro, ResistorColorTrioGenerator.genTestCase, ResistorColorTrioGenerator.genEnd)),
    ("Assemble", (AssembleGenerator.genIntro, AssembleGenerator.genTestCase, AssembleGenerator.genEnd)),
    ("Alphametics", (AlphameticsGenerator.genIntro, AlphameticsGenerator.genTestCase, AlphameticsGenerator.genEnd)),
    ("PascalsTriangle", (PascalsTriangleGenerator.genIntro, PascalsTriangleGenerator.genTestCase, PascalsTriangleGenerator.genEnd)),
    ("ResistorColorDuo", (ResistorColorDuoGenerator.genIntro, ResistorColorDuoGenerator.genTestCase, ResistorColorDuoGenerator.genEnd)),
    ("VariableLengthQuantity", (VariableLengthQuantityGenerator.genIntro, VariableLengthQuantityGenerator.genTestCase, VariableLengthQuantityGenerator.genEnd)),
    ("ReverseList", (ReverseListGenerator.genIntro, ReverseListGenerator.genTestCase, ReverseListGenerator.genEnd)),
    ("ResistorColor", (ResistorColorGenerator.genIntro, ResistorColorGenerator.genTestCase, ResistorColorGenerator.genEnd)),
    ("Strain", (StrainGenerator.genIntro, StrainGenerator.genTestCase, StrainGenerator.genEnd)),
    ("NucleotideCount", (NucleotideCountGenerator.genIntro, NucleotideCountGenerator.genTestCase, NucleotideCountGenerator.genEnd)),
    ("Hangman", (HangmanGenerator.genIntro, HangmanGenerator.genTestCase, HangmanGenerator.genEnd)),
    ("QueenAttack", (QueenAttackGenerator.genIntro, QueenAttackGenerator.genTestCase, QueenAttackGenerator.genEnd)),
    ("CustomSet", (CustomSetGenerator.genIntro, CustomSetGenerator.genTestCase, CustomSetGenerator.genEnd)),
    ("WordCount", (WordCountGenerator.genIntro, WordCountGenerator.genTestCase, WordCountGenerator.genEnd)),
    ("SgfParsing", (SgfParsingGenerator.genIntro, SgfParsingGenerator.genTestCase, SgfParsingGenerator.genEnd)),
    ("DndCharacter", (DndCharacterGenerator.genIntro, DndCharacterGenerator.genTestCase, DndCharacterGenerator.genEnd)),
    ("BankAccount", (BankAccountGenerator.genIntro, BankAccountGenerator.genTestCase, BankAccountGenerator.genEnd)),
    ("LinkedList", (LinkedListGenerator.genIntro, LinkedListGenerator.genTestCase, LinkedListGenerator.genEnd)),
    ("BinarySearchTree", (BinarySearchTreeGenerator.genIntro, BinarySearchTreeGenerator.genTestCase, BinarySearchTreeGenerator.genEnd)),
    ("BookStore", (BookStoreGenerator.genIntro, BookStoreGenerator.genTestCase, BookStoreGenerator.genEnd)),
    ("Dominoes", (DominoesGenerator.genIntro, DominoesGenerator.genTestCase, DominoesGenerator.genEnd)),
    ("HighScores", (HighScoresGenerator.genIntro, HighScoresGenerator.genTestCase, HighScoresGenerator.genEnd)),
    ("Isogram", (IsogramGenerator.genIntro, IsogramGenerator.genTestCase, IsogramGenerator.genEnd)),
    ("Pangram", (PangramGenerator.genIntro, PangramGenerator.genTestCase, PangramGenerator.genEnd)),
    ("ScrabbleScore", (ScrabbleScoreGenerator.genIntro, ScrabbleScoreGenerator.genTestCase, ScrabbleScoreGenerator.genEnd)),
    ("SquareRoot", (SquareRootGenerator.genIntro, SquareRootGenerator.genTestCase, SquareRootGenerator.genEnd)),
    ("SumOfMultiples", (SumOfMultiplesGenerator.genIntro, SumOfMultiplesGenerator.genTestCase, SumOfMultiplesGenerator.genEnd)),
    ("Sublist", (SublistGenerator.genIntro, SublistGenerator.genTestCase, SublistGenerator.genEnd)),
    ("AffineCipher", (AffineCipherGenerator.genIntro, AffineCipherGenerator.genTestCase, AffineCipherGenerator.genEnd)),
    ("Darts", (DartsGenerator.genIntro, DartsGenerator.genTestCase, DartsGenerator.genEnd)),
    ("HelloWorld", (HelloWorldGenerator.genIntro, HelloWorldGenerator.genTestCase, HelloWorldGenerator.genEnd)),
    ("Meetup", (MeetupGenerator.genIntro, MeetupGenerator.genTestCase, MeetupGenerator.genEnd)),
    ("NthPrime", (NthPrimeGenerator.genIntro, NthPrimeGenerator.genTestCase, NthPrimeGenerator.genEnd)),
    ("RelativeDistance", (RelativeDistanceGenerator.genIntro, RelativeDistanceGenerator.genTestCase, RelativeDistanceGenerator.genEnd)),
    ("House", (HouseGenerator.genIntro, HouseGenerator.genTestCase, HouseGenerator.genEnd)),
    ("TwelveDays", (TwelveDaysGenerator.genIntro, TwelveDaysGenerator.genTestCase, TwelveDaysGenerator.genEnd)),
    ("TwoBucket", (TwoBucketGenerator.genIntro, TwoBucketGenerator.genTestCase, TwoBucketGenerator.genEnd)),
    ("SecretHandshake", (SecretHandshakeGenerator.genIntro, SecretHandshakeGenerator.genTestCase, SecretHandshakeGenerator.genEnd)),
    ("RationalNumbers", (RationalNumbersGenerator.genIntro, RationalNumbersGenerator.genTestCase, RationalNumbersGenerator.genEnd)),
    ("Gigasecond", (GigasecondGenerator.genIntro, GigasecondGenerator.genTestCase, GigasecondGenerator.genEnd)),
    ("Camicia", (CamiciaGenerator.genIntro, CamiciaGenerator.genTestCase, CamiciaGenerator.genEnd)),
    ("Change", (ChangeGenerator.genIntro, ChangeGenerator.genTestCase, ChangeGenerator.genEnd)),
    ("Hamming", (HammingGenerator.genIntro, HammingGenerator.genTestCase, HammingGenerator.genEnd)),
    ("KindergartenGarden", (KindergartenGardenGenerator.genIntro, KindergartenGardenGenerator.genTestCase, KindergartenGardenGenerator.genEnd)),
    ("LineUp", (LineUpGenerator.genIntro, LineUpGenerator.genTestCase, LineUpGenerator.genEnd)),
    ("TwoFer", (TwoFerGenerator.genIntro, TwoFerGenerator.genTestCase, TwoFerGenerator.genEnd)),
    ("Yacht", (YachtGenerator.genIntro, YachtGenerator.genTestCase, YachtGenerator.genEnd)),
    ("DifferenceOfSquares", (DifferenceOfSquaresGenerator.genIntro, DifferenceOfSquaresGenerator.genTestCase, DifferenceOfSquaresGenerator.genEnd)),
    ("Knapsack", (KnapsackGenerator.genIntro, KnapsackGenerator.genTestCase, KnapsackGenerator.genEnd)),
    ("PalindromeProducts", (PalindromeProductsGenerator.genIntro, PalindromeProductsGenerator.genTestCase, PalindromeProductsGenerator.genEnd)),
    ("EliudsEggs", (EliudsEggsGenerator.genIntro, EliudsEggsGenerator.genTestCase, EliudsEggsGenerator.genEnd)),
    ("Etl", (EtlGenerator.genIntro, EtlGenerator.genTestCase, EtlGenerator.genEnd)),
    ("Clock", (ClockGenerator.genIntro, ClockGenerator.genTestCase, ClockGenerator.genEnd)),
    ("CollatzConjecture", (CollatzConjectureGenerator.genIntro, CollatzConjectureGenerator.genTestCase, CollatzConjectureGenerator.genEnd)),
    ("Diamond", (DiamondGenerator.genIntro, DiamondGenerator.genTestCase, DiamondGenerator.genEnd)),
    ("Raindrops", (RaindropsGenerator.genIntro, RaindropsGenerator.genTestCase, RaindropsGenerator.genEnd)),
    ("RnaTranscription", (RnaTranscriptionGenerator.genIntro, RnaTranscriptionGenerator.genTestCase, RnaTranscriptionGenerator.genEnd)),
    ("RunLengthEncoding", (RunLengthEncodingGenerator.genIntro, RunLengthEncodingGenerator.genTestCase, RunLengthEncodingGenerator.genEnd)),
    ("Transpose", (TransposeGenerator.genIntro, TransposeGenerator.genTestCase, TransposeGenerator.genEnd)),
    ("GameOfLife", (GameOfLifeGenerator.genIntro, GameOfLifeGenerator.genTestCase, GameOfLifeGenerator.genEnd)),
    ("LargestSeriesProduct", (LargestSeriesProductGenerator.genIntro, LargestSeriesProductGenerator.genTestCase, LargestSeriesProductGenerator.genEnd)),
    ("Matrix", (MatrixGenerator.genIntro, MatrixGenerator.genTestCase, MatrixGenerator.genEnd)),
    ("Wordy", (WordyGenerator.genIntro, WordyGenerator.genTestCase, WordyGenerator.genEnd)),
    ("ZebraPuzzle", (ZebraPuzzleGenerator.genIntro, ZebraPuzzleGenerator.genTestCase, ZebraPuzzleGenerator.genEnd)),
    ("ParallelLetterFrequency", (ParallelLetterFrequencyGenerator.genIntro, ParallelLetterFrequencyGenerator.genTestCase, ParallelLetterFrequencyGenerator.genEnd)),
    ("ComplexNumbers", (ComplexNumbersGenerator.genIntro, ComplexNumbersGenerator.genTestCase, ComplexNumbersGenerator.genEnd)),
    ("Allergies", (AllergiesGenerator.genIntro, AllergiesGenerator.genTestCase, AllergiesGenerator.genEnd)),
    ("AtbashCipher", (AtbashCipherGenerator.genIntro, AtbashCipherGenerator.genTestCase, AtbashCipherGenerator.genEnd)),
    ("RotationalCipher", (RotationalCipherGenerator.genIntro, RotationalCipherGenerator.genTestCase, RotationalCipherGenerator.genEnd)),
    ("ProteinTranslation", (ProteinTranslationGenerator.genIntro, ProteinTranslationGenerator.genTestCase, ProteinTranslationGenerator.genEnd)),
    ("PerfectNumbers", (PerfectNumbersGenerator.genIntro, PerfectNumbersGenerator.genTestCase, PerfectNumbersGenerator.genEnd)),
    ("Grep", (GrepGenerator.genIntro, GrepGenerator.genTestCase, GrepGenerator.genEnd)),
    ("RailFenceCipher", (RailFenceCipherGenerator.genIntro, RailFenceCipherGenerator.genTestCase, RailFenceCipherGenerator.genEnd)),
    ("Rectangles", (RectanglesGenerator.genIntro, RectanglesGenerator.genTestCase, RectanglesGenerator.genEnd)),
    ("Series", (SeriesGenerator.genIntro, SeriesGenerator.genTestCase, SeriesGenerator.genEnd)),
    ("SpaceAge", (SpaceAgeGenerator.genIntro, SpaceAgeGenerator.genTestCase, SpaceAgeGenerator.genEnd)),
    ("PrimeFactors", (PrimeFactorsGenerator.genIntro, PrimeFactorsGenerator.genTestCase, PrimeFactorsGenerator.genEnd)),
    ("AllYourBase", (AllYourBaseGenerator.genIntro, AllYourBaseGenerator.genTestCase, AllYourBaseGenerator.genEnd)),
    ("IsbnVerifier", (IsbnVerifierGenerator.genIntro, IsbnVerifierGenerator.genTestCase, IsbnVerifierGenerator.genEnd)),
    ("Luhn", (LuhnGenerator.genIntro, LuhnGenerator.genTestCase, LuhnGenerator.genEnd)),
    ("Say", (SayGenerator.genIntro, SayGenerator.genTestCase, SayGenerator.genEnd)),
    ("Acronym", (AcronymGenerator.genIntro, AcronymGenerator.genTestCase, AcronymGenerator.genEnd)),
    ("BinarySearch", (BinarySearchGenerator.genIntro, BinarySearchGenerator.genTestCase, BinarySearchGenerator.genEnd)),
    ("Connect", (ConnectGenerator.genIntro, ConnectGenerator.genTestCase, ConnectGenerator.genEnd)),
    ("CryptoSquare", (CryptoSquareGenerator.genIntro, CryptoSquareGenerator.genTestCase, CryptoSquareGenerator.genEnd)),
    ("PythagoreanTriplet", (PythagoreanTripletGenerator.genIntro, PythagoreanTripletGenerator.genTestCase, PythagoreanTripletGenerator.genEnd)),
    ("PhoneNumber", (PhoneNumberGenerator.genIntro, PhoneNumberGenerator.genTestCase, PhoneNumberGenerator.genEnd)),
    ("RomanNumerals", (RomanNumeralsGenerator.genIntro, RomanNumeralsGenerator.genTestCase, RomanNumeralsGenerator.genEnd)),
    ("Satellite", (SatelliteGenerator.genIntro, SatelliteGenerator.genTestCase, SatelliteGenerator.genEnd)),
    ("ArmstrongNumbers", (ArmstrongNumbersGenerator.genIntro, ArmstrongNumbersGenerator.genTestCase, ArmstrongNumbersGenerator.genEnd)),
    ("Grains", (GrainsGenerator.genIntro, GrainsGenerator.genTestCase, GrainsGenerator.genEnd)),
    ("Leap", (LeapGenerator.genIntro, LeapGenerator.genTestCase, LeapGenerator.genEnd)),
    ("FlattenArray", (FlattenArrayGenerator.genIntro, FlattenArrayGenerator.genTestCase, FlattenArrayGenerator.genEnd)),
    ("Forth", (ForthGenerator.genIntro, ForthGenerator.genTestCase, ForthGenerator.genEnd)),
    ("Triangle", (TriangleGenerator.genIntro, TriangleGenerator.genTestCase, TriangleGenerator.genEnd)),
    ("Anagram", (AnagramGenerator.genIntro, AnagramGenerator.genTestCase, AnagramGenerator.genEnd)),
    ("Bob", (BobGenerator.genIntro, BobGenerator.genTestCase, BobGenerator.genEnd)),
    ("MatchingBrackets", (MatchingBracketsGenerator.genIntro, MatchingBracketsGenerator.genTestCase, MatchingBracketsGenerator.genEnd)),
    ("ReverseString", (ReverseStringGenerator.genIntro, ReverseStringGenerator.genTestCase, ReverseStringGenerator.genEnd))
  ]

end Generator
