# 07: Maybe モナド

---
[< Previous: 06 Identity](../06-identity/) | [Next: 08 Either >](../08-either/)
---

**Source:** [`src/Exercises/E07Maybe.hs`](../../src/Exercises/E07Maybe.hs)

## 概要

Maybe は **失敗するかもしれない計算** を表すモナド。

```haskell
data Maybe a = Nothing | Just a
```

## 圏論的対応

関手 T(A) = 1 + A (余積, coproduct) に対応する。
ここで 1 は終対象 (terminal object, Haskellでは `()` や `Void` の型レベル)。

### η (return)
```
η_A : A → 1 + A
η(a) = Just a  -- 右への埋め込み (injection)
```

### μ (join)
```
μ_A : 1 + (1 + A) → 1 + A

μ(Nothing)       = Nothing   -- 外側が失敗
μ(Just Nothing)  = Nothing   -- 内側が失敗
μ(Just (Just a)) = Just a    -- 両方成功
```

**失敗の伝播** が μ の本質。どちらかが失敗したら全体が失敗する。

## 計算効果としての解釈

Maybe モナドの効果は **部分性** (partiality):
- 計算が値を返すかもしれないし、返さないかもしれない
- `>>=` は「前の計算が成功したら次へ進む」

```haskell
safeDivide :: Int -> Int -> Maybe Int
safeDivide _ 0 = Nothing
safeDivide x y = Just (x `div` y)

-- bind による連鎖: 途中で失敗したらそこで停止
compute :: Maybe Int
compute = Just 100 >>= \x ->
          safeDivide x 5 >>= \y ->
          safeDivide y 0 >>= \z ->  -- ここで Nothing
          Just (z + 1)              -- ここは実行されない
```

## 演習

`src/Exercises/E07Maybe.hs` を開いて:

1. `MyFunctor MyMaybe` を実装
2. `MyApplicative MyMaybe` を実装
3. `MyMonad MyMaybe` を実装

ヒント: パターンマッチで `MyNothing` と `MyJust` を分ける。
