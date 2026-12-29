-- EExercise 1
safeTail :: [a] -> [a]
safeTail [] = []
safeTail (x : xs) = xs

safeGuard :: [a] -> [a]
safeGuard xs
  | null xs = []
  | otherwise = xs

-- exercise 2
myOr :: Bool -> Bool -> Bool
myOr True True = True
myOr True False = True
myOr False True = True
myOr False False = False

-- >>>
pyt :: Int -> [(Int, Int, Int)]
pyt n = [(x, y, z) | x <- [1 .. n], y <- [1 .. n], z <- [1 .. n], x ^ 2 + y ^ 2 == z ^ 2]

-- >>
isPyt :: (Int, Int, Int) -> Bool
isPyt (x, y, z) = x ^ 2 + y ^ 2 == z ^ 2

factors n = [x | x <- [1 .. n], n `mod` x == 0]

perfects n = [x | x <- [1 .. n], sum (init (factors x)) == x]
