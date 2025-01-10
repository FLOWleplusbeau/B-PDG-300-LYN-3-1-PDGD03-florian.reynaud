{-
-- EPITECH PROJECT, 2025
-- B-PDG-300-LYN-3-1-PDGD03-florian.reynaud
-- File description:
-- Game
-}

-- Step 0
data Item = Sword | Bow | MagicWand deriving (Eq)

instance Show Item where
    show Sword = "sword"
    show Bow = "bow"
    show MagicWand = "magic wand"


-- Step 1
data Mob = Mummy 
         | Skeleton Item
         | Witch (Maybe Item)
         deriving (Eq, Show)

createMummy :: Mob -- a Mummy
createMummy = Mummy

createArcher :: Mob -- a Skeleton holding a Bow
createArcher = (Skeleton Bow)

createKnight :: Mob -- a Skeleton holding a Sword
createKnight = (Skeleton Sword)

createWitch :: Mob -- a Witch holding Nothing
createWitch = (Witch Nothing)

createSorceress :: Mob -- a Witch holding a MagicWand
createSorceress = (Witch (Just MagicWand))