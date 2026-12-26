-- ==========================================================================
-- Short exercises
-- ==========================================================================

palindrome :: [a] -> [a]
palindrome xs = reverse xs ++ xs

sumdown :: (Ord a, Num a) => a -> a
sumdown x
    | x < 0     = error "Input must not be negative"
    | x == 0    = 0 
    | otherwise = x + sumdown (x - 1)

myLength :: Num t => [a] -> t
myLength [] = 0
myLength (_:xs) = 1 + myLength xs

remove :: (Ord t, Num t) => [a] -> t -> [a]
remove [] _ = []
remove xs k
    | k < 1     = xs
remove (_:xs) 1 = xs
remove (x:xs) k = x : remove xs (k - 1) 

-- ==========================================================================
-- Actual lecture stuff: FP-6 Defining Functions
-- ==========================================================================
-- Thing nr. 1. Guards. 
-- Indent under the function, use |. Kinda works like if-then-else. Makes use of the "otherwise" function from prelude for else.
-- It's cause in Haskell condtitional must always be determined. So an if, must also have then-else. Guards allows us to write this more fluently. 
-- check how it can fx be used in the remove function
-- E.g, absolute functions.

ifAbs x = 
    if x >= 0 
    then x 
    else -x

myAbs :: Int -> Int
myAbs x
    | x >= 0 = x
    |otherwise = -x
