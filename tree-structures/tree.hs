{-

-- data BinIntTree = Empty | Branch Int BinIntTree BinIntTree

data TestTree = Branch TestTree TestTree TestTree deriving (Show)

getMiddle :: TestTree -> TestTree
getMiddle (Branch left middle right) = middle

data WNTree = Node Int [WNTree] deriving (Show)

getRootVal :: WNTree -> Int
getRootVal (Node a b) = a

myTree :: WNTree
myTree = Node 7 [Node 2 [], Node 42 []]

maxval :: WNTree -> Int
maxval (Node a b) = maximum (a : map maxval b)
-}
{-data TwoTree a = Node1 a | Node2 a (TwoTree a) (TwoTree a) | Node3 a (TwoTree a) (TwoTree a) (TwoTree a)

countNodes :: TwoTree a -> Int
countNodes (Node1 a) = 1
countNodes (Node2 a left right) = 1 + countNodes left + countNodes right
countNodes (Node3 a left middle right) = 1 + countNodes left + countNodes middle + countNodes right

treeHeight :: TwoTree a -> Int
treeHeight (Node1 a) = 1
treeHeight (Node2 a left right) = 1 + max (treeHeight left) (treeHeight right)
treeHeight (Node3 a left middle right) = 1 + max (max (treeHeight left) (treeHeight middle)) (treeHeight right) -}

data Tree a = Empty | Node a (Tree a) (Tree a) deriving (Show)

sumTree :: Tree Int -> Int
sumTree Empty = 0
sumTree (Node a left right) = a + sumTree left + sumTree right

qTree :: Tree Int
qTree = Node 7 (Node 17 (Node 9 Empty Empty) Empty) Empty

data SWComponent = Primitive String Int | Component String Int [SWComponent]

totalSize :: SWComponent -> Int
totalSize (Primitive name size) = size
totalSize (Component name size a) = size + sum (map totalSize a)

myComp :: SWComponent
myComp = Component "Button" 10 [Component "Markus" 20 [Primitive "Thomas" 30, Primitive "Jon" 20]]

maxval :: SWComponent -> Int
maxval (Primitive name size) = size
maxval (Component name size sub) = maximum (size : map maxval sub)

data Encyclopedia a = Entry String a [Encyclopedia a] deriving (Show)

myEntry :: Encyclopedia Int
myEntry = Entry "Nope" 10 [Entry "Book" 22 []]

containsKey :: String -> Encyclopedia a -> Bool
containsKey n (Entry name id sub)
  | n == name || any (containsKey n) sub = True
  | otherwise = False
