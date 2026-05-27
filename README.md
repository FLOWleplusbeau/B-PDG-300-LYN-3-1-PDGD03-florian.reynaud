# PDG Day 03

### Epitech — Daily Programming Exercises | Year 2

![Haskell](https://img.shields.io/badge/Haskell-5D4F85?style=for-the-badge&logo=haskell&logoColor=white)
![Year](https://img.shields.io/badge/Year-2025-blue?style=for-the-badge)
![Grade](https://img.shields.io/badge/Grade-59%2F59_tests-brightgreen?style=for-the-badge)

Day 03 of the PDG bootcamp focuses on Haskell type classes, algebraic data types, and functional data structures. Exercises cover modeling a game entity hierarchy with custom type class instances and implementing a binary search tree with Functor and Foldable instances.

## Exercises

### Game.hs

Models a simple RPG inventory and mob system using Haskell's algebraic data types and type classes.

- `Item` — a sum type representing the three possible weapons: `Sword`, `Bow`, and `MagicWand`, with a custom `Show` instance.
- `HasItem` — a type class with `getItem :: a -> Maybe Item` and a derived `hasItem` predicate. Implemented for `Mob`.
- `Mob` — a sum type for `Mummy`, `Skeleton Item`, and `Witch (Maybe Item)`, with pattern-matched `Show` output (e.g. `Skeleton Sword` displays as `"dead knight"`).
- Constructor helpers: `createMummy`, `createArcher`, `createKnight`, `createWitch`, `createSorceress` — each returning a specific `Mob` value.
- `create :: String -> Maybe Mob` — parses a mob name string and returns the corresponding `Mob` wrapped in `Maybe`.
- `equip :: Item -> Mob -> Maybe Mob` — equips an item on a `Skeleton` or `Witch`, returns `Nothing` for a `Mummy`.

### Tree.hs

Implements a generic binary search tree and makes it usable with Haskell's standard type class hierarchy.

- `Tree a` — a recursive algebraic data type with `Empty` and `Node (Tree a) a (Tree a)` constructors.
- `Functor` instance — `fmap` applies a function to every node value while preserving tree shape.
- `Foldable` instance — `foldr` performs an in-order right fold over the tree.
- `addInTree :: Ord a => a -> Tree a -> Tree a` — inserts a value into the correct position to maintain BST ordering.
- `listToTree :: Ord a => [a] -> Tree a` — builds a BST from a list using `foldr` over `addInTree`.
- `treeToList :: Tree a -> [a]` — flattens the tree back to a sorted list via in-order traversal.
- `treeSort :: Ord a => [a] -> [a]` — combines `listToTree` and `treeToList` to sort a list using the BST as an intermediate structure.

### bonus/test.hs

Two standalone utility functions extending list operations.

- `nub :: Eq a => [a] -> [a]` — removes duplicate elements from a list, keeping the last occurrence of each value.
- `isAcc :: [Int] -> Bool` — checks whether a list of integers is in non-decreasing (accumulating) order.

## Build & Run

The exercises are standalone Haskell source files with no external dependencies. You can load them directly in GHCi:

```bash
ghci Game.hs
ghci Tree.hs
ghci bonus/test.hs
```

If the project includes a Stack configuration:

```bash
stack build
stack ghci
```

Example GHCi usage:

```haskell
-- Game.hs
create "sorceress"     -- Just (Witch (Just MagicWand))
equip Sword createWitch  -- Just (Witch (Just Sword))

-- Tree.hs
treeSort [5, 2, 8, 1, 4]  -- [1,2,4,5,8]
fmap (*2) (listToTree [3,1,2])
```

---

Built as part of my Epitech curriculum (Promo 2028).
Check the rest of my projects at [github.com/FLOWleplusbeau](https://github.com/FLOWleplusbeau).
