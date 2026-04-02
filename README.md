# make-monad-hardcore

モナドを自分の手で作って理解する。型理論・圏論的な側面を交えて。

## 進め方

各 `src/Exercises/EXX_*.hs` ファイルの `undefined` を埋めていく。
ファイル内のコメントに理論的な解説がある。

テストを通すことで、実装が法則 (Functor法則、Monad法則など) を満たすか確認できる。

## 構成

| # | テーマ | ファイル | 内容 |
|---|--------|----------|------|
| 01 | Category | E01Category.hs | 圏の公理: identity, compose |
| 02 | Functor | E02Functor.hs | 関手の型クラス定義 |
| 03 | Natural Transformation | E03NaturalTransformation.hs | 自然変換、パラメトリック多相 |
| 04 | Applicative | E04Applicative.hs | モノイダル関手 |
| 05 | Monad | E05Monad.hs | モナドの型クラス、Kleisli圏 |
| 06 | Identity | E06Identity.hs | 最も単純なモナド |
| 07 | Maybe | E07Maybe.hs | 失敗の計算 (余積 1+A) |
| 08 | Either | E08Either.hs | エラー情報付き失敗 (e+A) |
| 09 | Reader | E09Reader.hs | 環境の読み取り (指数対象) |
| 10 | Writer | E10Writer.hs | ログの蓄積 (モノイド × 積) |
| 11 | State | E11State.hs | 状態 (Reader + Writer) |
| 12 | List | E12List.hs | 非決定性計算、遅延評価 |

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
