# make-monad-hardcore

モナドを自分の手で作って理解する。型理論・圏論的な側面を交えて。

## 進め方

1. 各章の `exercises/XX-topic/README.md` で理論を学ぶ
2. `src/Exercises/EXX*.hs` の `undefined` を埋める
3. `cabal test` でモナド法則が満たされているか QuickCheck で検証

## 構成

### Part 1: 圏論の基礎

| # | テーマ | ガイド | ソース | 内容 |
|---|--------|--------|--------|------|
| 01 | Category | [README](exercises/01-category/) | [E01Category.hs](src/Exercises/E01Category.hs) | 圏の公理: identity, compose |
| 02 | Functor | [README](exercises/02-functor/) | [E02Functor.hs](src/Exercises/E02Functor.hs) | 関手の型クラス定義 |
| 03 | Natural Transformation | [README](exercises/03-natural-transformation/) | [E03NaturalTransformation.hs](src/Exercises/E03NaturalTransformation.hs) | 自然変換、パラメトリック多相 |

### Part 2: Functor → Applicative → Monad

| # | テーマ | ガイド | ソース | 内容 |
|---|--------|--------|--------|------|
| 04 | Applicative | [README](exercises/04-applicative/) | [E04Applicative.hs](src/Exercises/E04Applicative.hs) | モノイダル関手 |
| 05 | Monad | [README](exercises/05-monad/) | [E05Monad.hs](src/Exercises/E05Monad.hs) | モナドの型クラス、Kleisli圏 |

### Part 3: 具体的なモナドを作る

| # | テーマ | ガイド | ソース | 内容 |
|---|--------|--------|--------|------|
| 06 | Identity | [README](exercises/06-identity/) | [E06Identity.hs](src/Exercises/E06Identity.hs) | 最も単純なモナド |
| 07 | Maybe | [README](exercises/07-maybe/) | [E07Maybe.hs](src/Exercises/E07Maybe.hs) | 失敗の計算 (余積 1+A) |
| 08 | Either | [README](exercises/08-either/) | [E08Either.hs](src/Exercises/E08Either.hs) | エラー情報付き失敗 (e+A) |
| 09 | Reader | [README](exercises/09-reader/) | [E09Reader.hs](src/Exercises/E09Reader.hs) | 環境の読み取り (指数対象) |
| 10 | Writer | [README](exercises/10-writer/) | [E10Writer.hs](src/Exercises/E10Writer.hs) | ログの蓄積 (モノイド × 積) |
| 11 | State | [README](exercises/11-state/) | [E11State.hs](src/Exercises/E11State.hs) | 状態 (Reader + Writer) |
| 12 | List | [README](exercises/12-list/) | [E12List.hs](src/Exercises/E12List.hs) | 非決定性計算、[遅延評価](exercises/12-list/LAZINESS.md) |

### Part 4: 発展

| # | テーマ | ガイド | ソース | 内容 |
|---|--------|--------|--------|------|
| 13 | Monad Transformer | [README](exercises/13-monad-transformer/) | [E13MonadTransformer.hs](src/Exercises/E13MonadTransformer.hs) | MaybeT, ReaderT, lift |
| 14 | Free Monad | [README](exercises/14-free-monad/) | [E14FreeMonad.hs](src/Exercises/E14FreeMonad.hs) | 自由構造、DSL、foldFree |

## 環境

```bash
# Docker でビルド & テスト
docker build -t make-monad-hardcore .
docker run --rm -v $(pwd):/workspace make-monad-hardcore cabal test --enable-tests
```

## テスト

`undefined` を埋めたら:

```bash
docker run --rm -v $(pwd):/workspace make-monad-hardcore cabal test --enable-tests
```

テストは QuickCheck でモナド法則 (左単位律・右単位律・結合律) を検証する。
