# 01: 圏 (Category)

---
[Next: 02 Functor >](../02-functor/)
---

**Source:** [`src/Exercises/E01Category.hs`](../../src/Exercises/E01Category.hs)

## 定義

**圏** C は以下の要素からなる:

1. **対象** (objects) の集まり Ob(C)
2. 任意の対象 A, B に対して **射** (morphisms) の集まり Hom(A, B)
3. **合成** (composition): 射 f : A → B と g : B → C に対して g ∘ f : A → C
4. **恒等射** (identity): 各対象 A に対して id_A : A → A

## 公理

1. **結合律**: h ∘ (g ∘ f) = (h ∘ g) ∘ f
2. **左単位律**: id ∘ f = f
3. **右単位律**: f ∘ id = f

## Hask圏

Haskellのプログラミングでは暗黙に「Hask圏」を使っている:

| 圏論 | Haskell |
|------|---------|
| 対象 | 型 (`Int`, `Bool`, `String`, ...) |
| 射   | 関数 (`a -> b`) |
| 合成 | `(.)` |
| 恒等射 | `id` |

## 演習

`src/Exercises/E01Category.hs` を開いて:

1. `identity` を実装せよ — 恒等射に対応
2. `compose` を実装せよ — 射の合成に対応

テスト: `cabal test` で結合律・単位律がQuickCheckで検証される。

## なぜ圏が大事か

圏論は「構造を保つ変換」の理論。
Haskellの型システムの多くの概念（Functor, Monad, ...）は
圏論の概念として定式化されており、その**法則**が正しさの基準になる。

「ある型クラスのインスタンスが正しい」とは
「圏論的な公理を満たす」ことと同義。
