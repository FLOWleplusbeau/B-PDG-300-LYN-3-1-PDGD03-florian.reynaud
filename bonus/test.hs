{-
-- EPITECH PROJECT, 2025
-- B-PDG-300-LYN-3-1-PDGD03-florian.reynaud
-- File description:
-- test
-}

nub :: (Eq a) => [a] -> [a]
nub [] = []
nub (x:xs)
    | elem x xs = nub xs
    | otherwise = x : nub xs

isAcc :: [Int] -> Bool
isAcc [] = True
isAcc [x] = True
isAcc (x:y:xs)
    | x <= y = True && isAcc (y:xs)
    | otherwise = False