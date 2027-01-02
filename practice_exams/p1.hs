-- ===========================
-- Exam Prep: Gemini
-- ============================

rotate :: [a] -> [a]
rotate [] = []
rotate (x : xs) = xs ++ [x]

rotateAll :: [[a]] -> [[a]]
rotateAll xs = map rotate xs

sumSquares :: (Num a) => [a] -> a
-- sumSquares [] = []
sumSquares xs = foldr (+) 0 (map (^ 2) xs)

andAll :: [Bool] -> Bool
andAll xs = foldr (&&) True xs

glue :: [String] -> String
glue xs = foldr (++) "" xs

totalChars :: [String] -> Int
totalChars xs = foldr (\s total -> length s + total) 0 xs

totalTrue :: [Bool] -> Int
totalTrue xs = foldr (\b acc -> if b == True then acc + 1 else acc) 0 xs

revFold :: [a] -> [a]
revFold xs = foldr (\x acc -> acc ++ [x]) [] xs

squaredDis :: (Num a) => [a] -> [a] -> a
squaredDis xs ys = sum (map (\x -> x ^ 2) (zipWith (-) xs ys))

parim :: (Eq a) => a -> [a] -> [(a, a)]
parim x ys = map (\y -> (x, y)) (filter (\y -> y /= x) ys)

data Coin = Head | Tail

data Shape = Circle Float | Rect Float Float

data WNTree = Node Int 
