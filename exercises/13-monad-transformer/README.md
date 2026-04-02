# 13: Monad Transformer

---
[< Previous: 12 List](../12-list/) | [Next: 14 Free Monad >](../14-free-monad/)
---

**Source:** [`src/Exercises/E13MonadTransformer.hs`](../../src/Exercises/E13MonadTransformer.hs)

## 問題: モナドは合成できない

関手の場合: F, G が関手なら F∘G も関手になる（`fmap` を二重に適用するだけ）。

モナドの場合: T, S がモナドでも T∘S は一般にモナドにならない。

### なぜか

`join` の型を考える:
```
join :: T(S(T(S(A)))) → T(S(A))
```

これを構成するには、内側の `S(T(...))` を `T(S(...))` に入れ替える
**分配法則** (distributive law) λ : S∘T ⇒ T∘S が必要。
これは任意のモナドペアに対して存在するとは限らない。

## 解決: Monad Transformer

各モナド T に対して「トランスフォーマー版」TT を定義する:

```haskell
class MonadTrans t where
  lift :: Monad m => m a -> t m a
```

`lift` は基底モナド `m` の計算を、効果が重ねられた `t m` に持ち上げる。

## 主要なトランスフォーマー

| 元のモナド | Transformer | 型の展開 |
|-----------|-------------|----------|
| Maybe     | MaybeT m    | m (Maybe a) |
| Either e  | ExceptT e m | m (Either e a) |
| Reader r  | ReaderT r m | r → m a |
| Writer w  | WriterT w m | m (w, a) |
| State s   | StateT s m  | s → m (s, a) |

## ReaderT パターン

実務では「ReaderT IO」パターンがよく使われる:
```haskell
type App a = ReaderT Config IO a
```

これは「設定を読みつつIOを行う」計算を表す。

## Identity との関係

Transformer に Identity を渡すと元のモナドに戻る:
```
ReaderT r Identity a  ≅  Reader r a
MaybeT Identity a     ≅  Maybe a
StateT s Identity a   ≅  State s a
```

これが E06 Identity が重要だと言った理由。

## 演習

`src/Exercises/E13MonadTransformer.hs` を開いて:

1. `MaybeT` の Functor / Applicative / Monad / MonadTrans を実装
2. `ReaderT` の Functor / Applicative / Monad / MonadTrans を実装

ヒント:
- `MaybeT`: 外側の `m` で bind し、内側の `MyMaybe` をパターンマッチ
- `ReaderT`: 環境 `r` を受け取って、基底モナド `m` に渡す
