{-import Distribution.Simple.BuildPaths (mkGenericSharedBundledLibName)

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
data TwoTree a = Node1 a | Node2 a (TwoTree a) (TwoTree a) | Node3 a (TwoTree a) (TwoTree a) (TwoTree a)

countNodes :: TwoTree a -> Int
countNodes (Node1 a) = 1
countNodes (Node2 a left right) = 1 + countNodes left + countNodes right
countNodes (Node3 a left middle right) = 1 + countNodes left + countNodes middle + countNodes right

treeHeight :: TwoTree a -> Int
treeHeight (Node1 a) = 1
treeHeight (Node2 a left right) = 1 + max (treeHeight left) (treeHeight right)
treeHeight (Node3 a left middle right) = 1 + max (max (treeHeight left) (treeHeight middle)) (treeHeight right)
