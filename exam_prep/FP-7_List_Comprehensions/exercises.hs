import Distribution.SPDX (LicenseListVersion (LicenseListVersion_3_10))
import Text.XHtml (base)

-- ==============================================
-- Lecture on list comprehensions
-- ==============================================

x = [x * x | x <- [1 .. 10]]

-- ==============================================
-- Dependent Generators
-- ==============================================

a :: [(Integer, Integer)]
a = [(x, y) | x <- [1 .. 3], y <- [x .. 3]]

myConcat xss = [x | xs <- xss, x <- xs]

factors :: Int -> [Int]
factors n = [x | x <- [1 .. n], n `mod` x == 0]

primeCheck :: Int -> Bool
primeCheck n = factors n == [1, n]

primes :: Int -> [Int]
primes z = [x | x <- [1 .. z], primeCheck x == True]
