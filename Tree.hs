{-
-- EPITECH PROJECT, 2025
-- B-PDG-300-LYN-3-1-PDGD03-florian.reynaud
-- File description:
-- Tree
-}

data Tree a = Empty
            | Node (Tree a) a (Tree a)
            deriving (Show)

instance Functor Tree where
    fmap _ Empty = Empty
    fmap f (Node left val right) = (Node (fmap f left) (f val) (fmap f right))

instance Foldable Tree where
    foldr _ acc Empty = acc
    foldr f acc (Node left val right) = foldr f (f val (foldr f acc right)) left

addInTree :: Ord a => a -> Tree a -> Tree a
addInTree x Empty = Node Empty x Empty
addInTree x1 (Node left x2 right)
    | x1 < x2 = (Node (addInTree x1 left) x2 right)
    | otherwise = (Node left x2 (addInTree x1 right))

listToTree :: Ord a => [a] -> Tree a
listToTree arr = foldr addInTree Empty arr

treeToList :: Tree a -> [a]
treeToList Empty = []
treeToList (Node left val right) = treeToList left ++ [val] ++ treeToList right

treeSort :: Ord a => [a] -> [a]
treeSort arr = treeToList (listToTree arr)
