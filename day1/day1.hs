import System.IO

inputFile :: FilePath
inputFile = "input2.txt"

main :: IO ()
main = do
    contents <- readFile inputFile
    putStr contents
