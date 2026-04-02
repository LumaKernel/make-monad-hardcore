# 09: Reader モナド

---
[< Previous: 08 Either](../08-either/) | [Next: 10 Writer >](../10-writer/)
---

**Source:** [`src/Exercises/E09Reader.hs`](../../src/Exercises/E09Reader.hs)

## 概要

Reader r は **共有された環境 r を読み取る計算** を表すモナド。

```haskell
newtype Reader r a = Reader { runReader :: r -> a }
```

計算が「環境」に依存するが、環境を変更はしない。

## 圏論的対応

関手 T(A) = r → A (指数対象, exponential object)。
Hom関手 Hom(r, -) : C → C の一種。

### η と μ
```
η_A : A → (r → A)
η(a) = \_ -> a         -- 定数関数 (const)

μ_A : (r → (r → A)) → (r → A)
μ(f) = \r -> f r r      -- 対角射 (diagonal)
```

μ の本質: **環境 r を2つの計算に同じものを渡す**。

## 随伴からの導出

Reader モナドは **随伴** (adjunction) から自然に生まれる:

```
(- × r) ⊣ (r → -)
```

- 左随伴 `(- × r)`: 環境 r を付加する
- 右随伴 `(r → -)`: 環境 r から値を得る

随伴の合成 `(r → -) ∘ (- × r)` がモナドを与え、
これが Reader モナドそのもの。

## 計算効果としての解釈

「設定」や「依存関係」を暗黙に受け渡す:

```haskell
data Config = Config { dbHost :: String, port :: Int }

getConnectionString :: Reader Config String
getConnectionString = do
  config <- ask
  return (dbHost config ++ ":" ++ show (port config))
```

## 演習

`src/Exercises/E09Reader.hs` を開いて:

1. `MyFunctor (Reader r)` を実装 — 関数合成と同じ
2. `MyApplicative (Reader r)` を実装
3. `MyMonad (Reader r)` を実装

ヒント: `myBind` の型を展開すると `(r -> a) -> (a -> r -> b) -> (r -> b)`。
環境 `r` を受け取って、最初の計算に渡し、その結果を次の関数に渡す。
