typeTest xs = take 1 xs

myShow (x : xs) = show x

listElement xs n = [xs !! (n - 1)]

reverseList [] = []
reverseList xs = myLastRecursive xs : reverseList (init xs)

myLast [] = []
myLast xs = drop (length xs - 1) xs

myLastRecursive [x] = x
myLastRecursive (_ : xs) = myLastRecursive xs

myLength [] = 0
myLength (_ : xs) = 1 + myLength xs

mySum [] = 0
mySum (x : xs) = x + mySum xs

swapFirstTwo [] = []
swapFirstTwo [x] = []
swapFirstTwo (x : y : zs) = y : x : zs

doubleAll [] = []
doubleAll (x : xs) = x * 2 : doubleAll xs

myEvenOdd :: (Integral a) => a -> String
myEvenOdd x =
  if mod x 2 == 0
    then "even"
    else "String"

myEvenOdd_2 :: (Integral a) => a -> Bool
myEvenOdd_2 x = mod x 2 == 0
