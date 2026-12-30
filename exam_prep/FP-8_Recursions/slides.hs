import GHC.Toolchain (MergeObjs (mergeObjsSupportsResponseFiles))

myProduct :: (Num a) => [a] -> a
myProduct [] = 1
myProduct (x : xs) = x * myProduct xs

myFac :: (Num a, Enum a) => a -> a
myFac n = myProduct [1 .. n]

fac1 :: (Eq a, Num a) => a -> a
fac1 0 = 1
fac1 n = n * fac1 (n - 1)

fac2 :: (Ord a, Num a) => a -> a
fac2 n
  | n <= 0 = 1
  | otherwise = n * fac2 (n - 1)

-- The assignment doesn't specify if factorial is limited to whole integers. This implementation doesnt, but if it is I would type restrict it to:
-- fac2 :: Int -> Int
-- also it doesnt work on negative numbers, but it should be for non-negative numbers anyway
-- fac1 crashes on negative number aswell, there is no case for what happens on recieving a neog
quicksort :: (Ord a) => [a] -> [a]
quicksort [] = []
quicksort (x : xs) = quicksort ys ++ [x] ++ quicksort zs
 where
  ys = [y | y <- xs, y <= x]
  zs = [z | z <- xs, z > x]

append :: [a] -> [a] -> [a]
append [] ys = ys
append (x : xs) ys = x : append xs ys

qReverse :: [a] -> [a]
qReverse [] = []
qReverse (x : xs) = append (qReverse xs) [x]

-- takes [1..3] gives append (append (qReverse [2,3]) [1] )
-- this procedure is followed on each step
-- [] just gives empty list
-- [x] gives [x], as it:
--                       append (qReverse []) [x]
--                       append [] [x]
--                       = [x]

qConcat :: [[a]] -> [a]
qConcat [] = []
qConcat (xs : xss) = append xs (qConcat xss)

qMerge :: (Ord a) => [a] -> [a] -> [a]
qMerge [] ys = quicksort ys
qMerge xs ys = quicksort (append xs ys)
