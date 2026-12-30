-- ========================================
-- Higher Order Functions
-- ========================================
-- Higher order functions, very simply said is a function that takes one or more functions, as an argument 
-- OR returns one or more functions as a result
--simple example

f x = x * 2

twice :: (a -> a) -> a -> a
twice f x = f (f x)

-- map. map is a higher order prelude funcition, that applies another function to every element of a given list.
-- map :: (a -> b) -> [a] -> [b]
-- example: 

a = map (+1) [1..10] 

myMap f xs = [x | x <- xs]

myMap2 f [] = []
myMap2 f (x:xs) = f x : map f xs

-- filter. Filter is a prelude higher order function that filters and selects every element in a list that fulfills a certain requirement. 
-- the video showed an example where its used with the prelude function even.
-- filter :: (a -> Bool) -> [a] -> [a]
-- recursive definition

filter :: (a-> Bool) -> [a] -> [a]
filter p [] = []
filter p (x:xs)
  | p x = x : filter p xs
  |otherwise = filter p xs
