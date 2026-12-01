import Data.List (group, sort, sortOn)
import Data.Ord (Down(..))
import System.IO
import Text.Printf (printf)

inputFile :: FilePath
inputFile = "input2.txt"

three :: ([Int], Bool) -> [Int]
three (ids, top) =
    let
        sortedIds = sort ids

        groupedIds = group sortedIds

        frequencies = map (\(x:xs) -> (1 + length xs, x)) groupedIds

        sortedFreqs = case top of
            True -> sortOn (Down . fst) frequencies
            False -> sort frequencies

        threePairs = take 3 sortedFreqs

        result = map snd threePairs
    in
        result

main :: IO ()
main = do
    contents <- readFile inputFile

    let
        fileLines = lines contents

        ids :: [Int]
        ids = map read fileLines

        topThree = three (ids, True)
        bottomThree = three (ids, False)

        topProd = product topThree
        bottomProd = product bottomThree

    printf "Product of top three: %d, product of bottom three: %d" (topProd :: Int) (bottomProd :: Int)
