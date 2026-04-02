# 10: Writer モナド

---
[< Previous: 09 Reader](../09-reader/) | [Next: 11 State >](../11-state/)
---

**Source:** [`src/Exercises/E10Writer.hs`](../../src/Exercises/E10Writer.hs)

## 概要

Writer w は **ログ w を蓄積する計算** を表すモナド。
w は **モノイド** でなければならない。

```haskell
newtype Writer w a = Writer { runWriter :: (w, a) }
```

## モノイドが必要な理由

モノイド (w, mempty, mappend) の3つの要素が η と μ に対応:

```
η(a) = (mempty, a)         -- 空のログで開始
μ(w1, (w2, a)) = (w1 <> w2, a)  -- ログを結合
```

- `mempty`: 「何も書かない」
- `mappend`: 「ログを連結する」

モノイド法則がモナド法則の成立を保証する。

## 圏論的対応

関手 T(A) = w × A (積, product)。

## Reader との双対性

| Reader | Writer |
|--------|--------|
| r → A (指数) | w × A (積) |
| 環境を読む | ログを書く |
| 環境は共有 | ログは蓄積 |
| 随伴の右 | 随伴の左 |

随伴 `(- × w) ⊣ (w → -)` において:
- **Writer** は左随伴 `(- × w)` から来る comonad... ではなく、
  モノイド構造を使ってモナドを構成する。

## 演習

`src/Exercises/E10Writer.hs` を開いて:

1. `MyFunctor (Writer w)` を実装
2. `MyApplicative (Writer w)` を実装 (MyMonoid w が必要)
3. `MyMonad (Writer w)` を実装

ヒント: `myBind` の型を展開すると `(w, a) -> (a -> (w, b)) -> (w, b)`。
ログ `w` を `myMappend` で結合する。
