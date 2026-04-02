# 11: State モナド

---
[< Previous: 10 Writer](../10-writer/) | [Next: 12 List >](../12-list/)
---

**Source:** [`src/Exercises/E11State.hs`](../../src/Exercises/E11State.hs)

## 概要

State s は **状態 s を読み書きする計算** を表すモナド。

```haskell
newtype State s a = State { runState :: s -> (s, a) }
```

Reader (読むだけ) と Writer (書くだけ) を合成したもの。

## 圏論的対応

関手 T(A) = s → (s × A)。

随伴 `(- × s) ⊣ (s → -)` から得られるモナドの合成:
```
T = (s → -) ∘ (- × s) = s → (s × -)
```

### η と μ
```
η(a) = \s -> (s, a)              -- 状態を変えない
μ(f) = \s -> let (s', g) = f s   -- 最初の計算を実行
              in g s'             -- 新状態で次の計算を実行
```

## Reader + Writer = State

| | 読み | 書き |
|--|------|------|
| Reader r | ✓ | ✗ |
| Writer w | ✗ | ✓ |
| State s  | ✓ | ✓ |

State は「入力として状態を受け取り、出力として新しい状態と結果を返す」。

## 基本操作

```haskell
get    :: State s s          -- 現在の状態を取得
put    :: s -> State s ()    -- 状態を上書き
modify :: (s -> s) -> State s ()  -- 状態を変更
```

## 演習

`src/Exercises/E11State.hs` を開いて:

1. `MyFunctor (State s)` を実装
2. `MyApplicative (State s)` を実装
3. `MyMonad (State s)` を実装

ヒント: `myBind` の型を展開すると
`(s -> (s, a)) -> (a -> s -> (s, b)) -> (s -> (s, b))`。
状態を順に受け渡していく。
