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
