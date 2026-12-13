-- f :: Ord a => [a] -> [a]
f [] = []
f (x:xs) = f ys ++ [x] ++ f zs
    where
        ys = [a | a <- xs, a <= x]
        zs = [b | b <- xs, b > x]

-- q is incorrect as it onl sorts once. No recursion!!!

q [] = []
q (x:xs) =  ys ++ [x] ++  zs
    where
        ys = [a | a <- xs, a <= x]
        zs = [b | b <- xs, b > x]
