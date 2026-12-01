import Data.List (group, sort, sortOn)
import Data.Ord (Down(..))
import System.IO

inputFile :: FilePath
inputFile = "input2.txt"

topThreeCommon :: [Int] -> [Int]
topThreeCommon ids =
    let
        sortedIds = sort ids

        groupedIds = group sortedIds

        frequencies = map (\g -> (length g, head g)) groupedIds

        sortedFreqs = sortOn (Down . fst) frequencies

        topThreePairs = take 3 sortedFreqs

        result = map snd topThreePairs
    in
        result

main :: IO ()
main = do
    contents <- readFile inputFile

    let
        fileLines = lines contents

        ids :: [Int]
        ids = map read fileLines

        topThree = topThreeCommon ids

        prod = product topThree

    print prod
