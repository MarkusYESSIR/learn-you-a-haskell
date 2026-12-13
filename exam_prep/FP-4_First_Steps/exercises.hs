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
