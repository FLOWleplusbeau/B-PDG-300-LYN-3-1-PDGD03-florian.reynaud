{-
-- EPITECH PROJECT, 2025
-- B-PDG-300-LYN-3-1-PDGD03-florian.reynaud
-- File description:
-- Tree
-}

data Tree a = Empty
            | Node (Tree a) a (Tree a)


instance Show a => Show (Tree a) where
    show Empty = "Empty"
    show (Node Empty x Empty) = "Node Empty "  ++ show x ++ " Empty" 
    show (Node Empty x right) = "Node Empty " ++ show x ++ " (" ++ show right ++ ")" 
    show (Node left x Empty) = "Node" ++ " (" ++ show left ++ ")"  ++ show x ++ " Empty" 
    show (Node left x right) = "Node (" ++ show left ++ ") " ++ show x ++ " (" ++ show right ++ ")" 
