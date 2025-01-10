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
class HasItem a where
    getItem :: a -> (Maybe Item)
    hasItem :: a -> Bool
    hasItem a = case getItem a of
        Just _ -> True
        Nothing -> False

data Mob = Mummy 
         | Skeleton Item
         | Witch (Maybe Item)
         deriving (Eq)

instance Show Mob where
    show Mummy = "mummy"
    show (Skeleton Sword) = "dead knight"
    show (Skeleton Bow) = "doomed archer"
    show (Skeleton item) = "skeleton holding a " ++ (show item)
    show (Witch Nothing) = "witch"
    show (Witch (Just MagicWand)) = "sorceress"
    show (Witch (Just item)) = "witch holding a " ++ (show item)

instance HasItem Mob where
    getItem Mummy = Nothing
    getItem (Skeleton item) = (Just item)
    getItem (Witch (Just item)) = (Just item)
    getItem _ = Nothing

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

create :: String -> Maybe Mob
create "mummy" = (Just createMummy)
create "doomed archer" = (Just createArcher)
create "dead knight" = (Just createKnight)
create "witch" = (Just createWitch)
create "sorceress" = (Just createSorceress)
create _ = Nothing

equip :: Item -> Mob -> Maybe Mob
equip _ Mummy = Nothing
equip item (Witch _)  = (Just (Witch (Just item)))
equip item (Skeleton _)  = (Just (Skeleton item))

