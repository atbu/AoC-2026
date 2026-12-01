import Data.List (group, sort, sortOn)
import Data.Ord (Down(..))
import System.IO
import Text.Printf (printf)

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

bottomThreeCommon :: [Int] -> [Int]
bottomThreeCommon ids =
    let
        sortedIds = sort ids

        groupedIds = group sortedIds

        frequencies = map (\g -> (length g, head g)) groupedIds

        sortedFreqs = sort frequencies

        bottomThreePairs = take 3 sortedFreqs

        result = map snd bottomThreePairs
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
        bottomThree = bottomThreeCommon ids

        topProd = product topThree
        bottomProd = product bottomThree

    printf "Product of top three: %d, product of bottom three: %d" topProd bottomProd
