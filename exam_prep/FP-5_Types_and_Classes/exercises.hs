onlyEven :: Integral a => [a] -> [a]
onlyEven [] = []
onlyEven (x:xs) 
    | even x = x : onlyEven xs
    | otherwise = onlyEven xs



-- These two functions produce the same result but the way they go about it is different. Add takes in a tupple containing two
-- inputs, and then perform the function (body on them both. add' Takes in input x performs the function on it, then input y and 
-- performs the function that has already taken input x. 
-- add' is called a curried funciton (after some math guy). It's unique for askell as it actually fermos the function twice. 
-- once for arg x, then again for arg y, but with the function which has already been called on x. It kinda feel like a loop

add :: Integral a => (a, a) -> a 
add (x,y) = x + y

add' :: Integral a => a -> a -> a
add' x y = x + y

mult :: Int -> (Int -> (Int -> Int))
-- same ass mult :: Int -> Int -> Int -> Int. This is the same as braketing to the right.
mult x y z = x*y*z

-- Polymorphic function: Takes in a type variable, and returns a specific type
myLength :: [a] -> Int
myLength [] = 0
myLength (_:xs) = 1 + myLength xs

-- Overloaded function: A polymorphic function is called overloaded if it takes in one or more Class constraints
-- try running :t on + in ghci you will get
-- ghci :t (+)
-- (+) :: Num a => a -> a -> a

-- Num a => being the class constraint
swapFirstTwo :: [a] -> [a]
swapFirstTwo [] = []
swapFirstTwo [x] = []
swapFirstTwo (x:y:zs) = y : x : zs


doubleAll [] = []
doubleAll (x:xs) = x*2 : doubleAll xs

last2 [x] = x
last2 (_:xs) = last2 xs
