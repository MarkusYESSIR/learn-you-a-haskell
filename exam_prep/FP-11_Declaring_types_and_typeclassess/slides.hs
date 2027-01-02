import Data.Fixed (E0)

-- Type declaration is used to define new types, based on existing ones.
-- It can be used to simplify type declaration.
-- You can "store" a dype declaration in a variable and just declare that variable as the type
-- It's done via the keyword: type
-- example:

type Pos = (Int, Int)

-- this declares a new type, that is a tuple of two Int's.

origin :: Int -> Int -> Pos
origin x y = (x, y)

left :: Pos -> Pos
left (x, y) = (x - 1, y)

-- New types can be nested but NOT recursive:
type Trans = Pos -> Pos

-- ALL Good

-- Not allowed:
-- type Tree = (Int,Tree)
-- I cant have a type delcaration that calls itself.

-- Another way of declaring types is via the data keyword
-- type keyword is used to declare a waviarlbe new type of types that already exists.
-- data is used for declaring completely new types
-- example from Prelude

data Bool = False | True

-- Type and Constructor names must always begin with an uppercase letters
-- Values of new types can be used the same as values of existing type
-- example:

data Answer = Yes | No | Unknown

answers :: [Answer]
answers = [Yes, No, Unknown]

qflip :: Answer -> Answer
qflip Yes = No
qflip No = Yes
qflip Unknown = Unknown

-- The constructors in a datatype can also have parameters.
data Shape = Circle Float | Rect Float Float

square :: Float -> Shape
square n = Rect n n

area :: Shape -> Float
area (Circle r) = 3.14 * r ^ 2
area (Rect x y) = x * y

data Maybe a = Nothing | Just a

data Nat = Zero | Succ Nat deriving (Show, Eq)

nat2Int :: Nat -> Int
nat2Int Zero = 0
nat2Int (Succ n) = 1 + nat2Int n

myNat :: Nat
myNat = Succ (Succ (Zero))
