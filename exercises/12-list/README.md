# 12: List モナド

---
[< Previous: 11 State](../11-state/) | [Next: 13 Monad Transformer >](../13-monad-transformer/)
---

**Source:** [`src/Exercises/E12List.hs`](../../src/Exercises/E12List.hs)

## 概要

List は **非決定性計算** (nondeterministic computation) を表すモナド。

```haskell
data List a = Nil | Cons a (List a)
```

## 圏論的対応

自由モノイド関手:
```
T(A) = 1 + A + A×A + A×A×A + ...  (A の有限列)
```

### η と μ
```
η(a) = [a]        -- singleton list
μ(xss) = concat xss  -- リストの平坦化
```

### bind
```
xs >>= f = concat (map f xs) = concatMap f xs
```

各要素に対して「可能な結果のリスト」を計算し、全てを集めて平坦化する。

## 非決定性の直感

```haskell
-- 2つのサイコロの目の組み合わせ
dice :: [(Int, Int)]
dice = [1..6] >>= \x ->
       [1..6] >>= \y ->
       return (x, y)
-- [(1,1),(1,2),...,(6,6)] の36通り
```

リスト内包表記はこのモナドの糖衣構文:
```haskell
dice = [(x, y) | x <- [1..6], y <- [1..6]]
```

## 遅延評価との関係

詳しくは [LAZINESS.md](./LAZINESS.md) を参照。

コンスセル (`:`) と遅延評価の組み合わせにより:
- 無限リストが扱える
- 変換の合成が効率的
- 代数 (fold) と余代数 (unfold) の両方の性質を持つ

## 演習

`src/Exercises/E12List.hs` を開いて:

1. `MyFunctor MyList` を実装
2. `MyApplicative MyList` を実装
3. `MyMonad MyList` を実装

ヒント: `myBind` は `myConcat (myFmap f xs)` で実装できる。
つまり `join ∘ fmap f` = `concatMap f`。
