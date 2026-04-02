# 03: 自然変換 (Natural Transformation)

---
[< Previous: 02 Functor](../02-functor/) | [Next: 04 Applicative >](../04-applicative/)
---

**Source:** [`src/Exercises/E03NaturalTransformation.hs`](../../src/Exercises/E03NaturalTransformation.hs)

## 定義

関手 F, G : C → D に対して、**自然変換** η : F ⇒ G は
各対象 A ∈ C に対して射 η_A : F(A) → G(A) を与え、
以下の **自然性条件** (naturality condition) を満たす:

```
任意の射 f : A → B に対して
  η_B ∘ F(f) = G(f) ∘ η_A
```

## 可換図式

```
    F(A) ──F(f)──▶ F(B)
     │                │
    η_A              η_B
     │                │
     ▼                ▼
    G(A) ──G(f)──▶ G(B)
```

この四角形が **可換** (commute) である = どちらの経路を辿っても同じ結果。

## Haskellでの対応

自然変換は **多相関数** `forall a. f a -> g a` に対応する。

```haskell
type NaturalTransformation f g = forall a. f a -> g a
```

### 具体例

```haskell
-- Maybe → [] への自然変換
maybeToList :: Maybe a -> [a]
maybeToList Nothing  = []
maybeToList (Just x) = [x]

-- [] → Maybe への自然変換 (先頭要素を取る)
listToMaybe :: [a] -> Maybe a
listToMaybe []    = Nothing
listToMaybe (x:_) = Just x
```

## パラメトリック多相と自然性

Wadlerの "Theorems for free!" (1989) の重要な帰結:

> パラメトリック多相な関数 `forall a. f a -> g a` は
> 自動的に自然性条件を満たす。

つまりHaskellでは自然性条件を「証明」する必要がない。
型システムが保証してくれる。これはパラメトリック多相の強力さの表れ。

## なぜ自然変換が重要か

- `return` (Monadのη) は自然変換 Id ⇒ T
- `join` (Monadのμ) は自然変換 T∘T ⇒ T
- モナド法則は自然変換の等式として表現される

圏論では「関手の圏」（対象が関手、射が自然変換）を考える。
モナドはこの枠組みの上に構築される。
