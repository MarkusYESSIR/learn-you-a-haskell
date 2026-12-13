-- Function that doubles a number
double :: Num a => a -> a
double x = x + x
-- quadruble uses that nestet function to qadruble the input. Funciton within a funciton
quadruple :: Num a => a -> a
quadruple x = 
    double (double x)

-- Function that triples an input
triple :: Num a => a -> a
triple x = x * 3
-- Funciton that uses said input to triple the triple. 
ninefold :: Num a => a -> a
ninefold x = triple (triple x)

myFactorial n = product [1..n]

-- added error message as you cannot divide by 0:)
myAverage [] = error "cannot divide by zero"
myAverage x = 
    sum x `div` length x

myLast (x) = 
    drop (length x) - 1
    
