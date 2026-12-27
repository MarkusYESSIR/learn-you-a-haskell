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
-- Guards avoids this nested if statement hell.
-- E.g, absolute functions.

ifAbs x = 
    if x >= 0 
    then x 
    else -x

myAbs :: Int -> Int
myAbs x
    | x >= 0 = x
    |otherwise = -x

-- If can be nested: example of signum implementation:
mySignum x = 
    if x < 0 
        then -1
        else
            if x == 0 
                then 0
                else 1

gSignum :: (Ord t, Num t) => t -> t
gSignum x 
    | x < 0     = -1
    | x == 0    = 0
    | x > 0     = 1
-- =========================================================================
-- Pattern matching
-- =========================================================================
-- mainly used for defining base cases. like what to do when hitting 0, 1 (-1) etc. 


-- =========================================================================
-- List patterns
-- =========================================================================
-- It's that cool stuff, when you deconstruct a list on the left side of = via :, such as (x:xs), or (x:y:zs), to isolate specific entries.

myHead :: [a] -> a
myHead (x:_) = x

myTail :: [a] -> [a]
myTail [] = error "Must not be list cannot be empty"
myTail (_:xs) = xs


