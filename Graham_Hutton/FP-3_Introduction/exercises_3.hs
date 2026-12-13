f [] = []
f (x:xs) = f ys ++ [x] ++ f zs
    where
        ys = [a | a <- xs, a <= x]
        zs = [b | b <- xs, b > x]

q [] = []
q (x:xs) =  ys ++ [x] ++  zs
    where
        ys = [a | a <- xs, a <= x]
        zs = [b | b <- xs, b > x]


-- Base case of [] returns [] (empty list)
-- Basic quicksort
-- Also works for negative numbers and 0.
-- It's a recursive function, so if i where to remove "f" from the body if would only sort once. 
-- (x:xs) is used to pick the pivot. 
