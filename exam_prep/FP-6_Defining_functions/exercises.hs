import Control.Monad (when)

-- ==========================================================================
-- Short exercises
-- ==========================================================================

palindrome :: [a] -> [a]
palindrome xs = reverse xs ++ xs

sumdown :: (Ord a, Num a) => a -> a
sumdown x
  | x < 0 = error "Input must not be negative"
  | x == 0 = 0
  | otherwise = x + sumdown (x - 1)

myLength :: (Num t) => [a] -> t
myLength [] = 0
myLength (_ : xs) = 1 + myLength xs

remove :: (Ord t, Num t) => [a] -> t -> [a]
remove [] _ = []
remove xs k
  | k < 1 = xs
remove (_ : xs) 1 = xs
remove (x : xs) k = x : remove xs (k - 1)

-- ==========================================================================
-- Actual lecture stuff: FP-6 Defining Functions
-- ==========================================================================
-- Thing nr. 1. Guards.
-- Indent under the function, use |. Kinda works like if-then-else. Makes use of the "otherwise" function from prelude for else.
-- It's cause in Haskell condtitional must always be determined. So an if, must also have then-else. Guards allows us to write this more fluently.
-- you can kinda skip the else.
-- Check how it can fx be used in the remove function
-- Guards avoids this nested if statement hell.
-- E.g, absolute functions.

ifAbs x =
  if x >= 0
    then x
    else -x

myAbs :: Int -> Int
myAbs x
  | x >= 0 = x
  | otherwise = -x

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
  | x < 0 = -1
  | x == 0 = 0
  | x > 0 = 1

-- =========================================================================
-- Pattern matching
-- =========================================================================
-- mainly used for defining base cases. like what to do when hitting 0, 1 (-1) etc.
-- Here it guarantess that if a list with a single element is given if will return, that instead of an empty list.
-- restrictions / rules are read top to bottom. What comes first is the rule that overrides the second.

pm :: [a] -> [a]
pm [] = []
pm [a] = [a]
pm (_ : xs) = xs

-- =========================================================================
-- List patterns
-- =========================================================================
-- It's that cool stuff, when you deconstruct a list on the left side of "=" via :, such as (x:xs), or (x:y:zs), to isolate specific entries.

-- >>>
myHead :: [a] -> a
myHead (x : _) = x

myTail :: [a] -> [a]
myTail [] = error "Must not be list cannot be empty"
myTail (_ : xs) = xs

-- the [] one is pattern matching

-- =========================================================================
-- Lambda Functions
-- =========================================================================
-- Lambda functions are nameless functions, usually they are not used singedhandely, but they can be quite usefull, when you need a quick calculation
-- And there is no need for a seperate function declaration.
-- they are declared via the \ inside (). E.g., (\x -> x + +)
-- When writing currying functions such as: add x y = x + y, whats actually happening behind the scene is (\x -> (\y -> x + y))
-- the lamda x is called on lambda y, which add x and y
-- >>>
add :: (Num a) => a -> a -> a
add = (\x -> (\y -> x + y))

-- Lambda functions can be used to avoid making function that will only be used once.
-- In this case its instead of using the "map" function.
timeTwo :: (Num a) => [a] -> [a]
timeTwo [] = []
timeTwo (x : xs) = (\a -> (* 2) a) x : timeTwo xs

-- =========================================================================
-- Operator sections
-- =========================================================================
-- convert an infix operator to a prefix by putting it in (), like 2 + 2, can be written as (+) 2 2. this turns it into a curried function.
incR x = (+ 1) x

-- >>>
foo x = (+ 1) x
