qReplicate :: Int -> a -> [a]
qReplicate x y 
  | x <= 0 = []
  | otherwise = y : qReplicate (x - 1) y


remove :: Int -> [a] -> [a]
remove _ [] = []
remove n (x:xs) 
  | n <= 0 = x:xs 
remove 1 (_:xs) = xs
remove n (x:xs) = x : remove (n-1) xs

index :: [a] -> Int -> a
index [] _ = error "list must not be empty"
index (x:_) 1 = x
index (_:xs) y
  | y <= 0 = error "input a positive number"
  | otherwise = index xs (y - 1)

sIndex :: [a] -> Int -> a
sIndex (x:_) 0 = x
sIndex (_:xs) n = xs !! (n - 1) 

insert :: Int -> [Int] -> [Int]
insert 0 (x:xs) = (x:xs)
insert 1 (x:xs) = 1 : x : xs
insert n (x:xs) = x : insert (n - 1) xs

insert2 :: Int -> [Int] -> [Int]
insert2 n (x:xs)
  | n <= x = n : x : xs
  | n > x = x : insert2 n xs
