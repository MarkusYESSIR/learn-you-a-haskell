-- length gets the length of a list
-- head retrieves the first element of a list
-- tail retrieves all but the first element of a list
-- show prints to terminal

headOrTail x = 
    if length x >= 5
        then show (head x)
        else show (tail x)


-- take is used for taking. takes the first x elements of a list

selectElements x = take x

-- !! is the index operator. It's an infix operator. Give the list then at which inde to take
-- btw you count from 0.

indexing x y = x !! y

-- dop removes everything before the index given.
removeIndex x y = x `drop` y

-- sum. It sums

summation x = sum x

append x y = x ++ y

-- shows as String?
showHead (x:xs) = show x

showTail (x:xs) = show xs

-- my implementaiton of last
myLast (xs) = xs !! (length xs - 1 )


-- my implementation of init
myInit xs = take (length xs - 1) xs

myHead xs = take (length xs - (length xs -1)) xs

myHead_2 xs = xs !! 0

myHead_3 xs = take 1 xs

myTail xs = drop 1 xs

mySecond xs = xs !! 1

middleDrop n xs = take (length xs - 2 * n)  (drop n xs) 

ends xs = [head xs] ++ [last xs]
ends_2 xs = [head xs, last xs]

myReverse xs = reverse xs

-- surrounds the list xs in with n on both sides.
surround n xs = n:xs ++ [n]

--function that returns True if empty and False if not empty

isEmpty [] = True
isEmpty (_:_) = False
