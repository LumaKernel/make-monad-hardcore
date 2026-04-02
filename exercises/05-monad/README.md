# 05: モナド (Monad)

---
[< Previous: 04 Applicative](../04-applicative/) | [Next: 06 Identity >](../06-identity/)
---

**Source:** [`src/Exercises/E05Monad.hs`](../../src/Exercises/E05Monad.hs)

## 圏論的定義

圏 C 上の **モナド** は三つ組 (T, η, μ):

- **自己関手** T : C → C
- **自然変換** η : Id ⇒ T (unit / return)
- **自然変換** μ : T∘T ⇒ T (multiplication / join)

## モナド法則

可換図式として:

### 左単位律: μ ∘ η_T = id_T
```
    T ──η_T──▶ T∘T
    │            │
   id_T          μ
    │            │
    ▼            ▼
    T            T
```

### 右単位律: μ ∘ T(η) = id_T
```
    T ──T(η)──▶ T∘T
    │             │
   id_T           μ
    │             │
    ▼             ▼
    T             T
```

### 結合律: μ ∘ T(μ) = μ ∘ μ_T
```
    T∘T∘T ──T(μ)──▶ T∘T
      │                │
     μ_T               μ
      │                │
      ▼                ▼
     T∘T ────μ────▶   T
```

## Haskellでの2つの定式化

### join + return (圏論的)
```haskell
return :: a -> m a           -- η
join   :: m (m a) -> m a     -- μ
```

### bind + return (Kleisli的)
```haskell
return :: a -> m a
(>>=)  :: m a -> (a -> m b) -> m b
```

関係: `m >>= f = join (fmap f m)`

## Kleisli圏

モナド T から **Kleisli圏** C_T が構成できる:

| Kleisli圏 | 定義 |
|-----------|------|
| 対象 | C と同じ |
| 射 A → B | C での A → T(B) |
| 合成 g >=> f | μ ∘ T(g) ∘ f |
| 恒等射 | η (return) |

**Kleisli圏が圏の公理を満たす ⟺ モナド法則が成り立つ**

これがモナド法則の「本当の意味」。

## bind版のモナド法則

1. `return a >>= f = f a` (左単位律)
2. `m >>= return = m` (右単位律)
3. `(m >>= f) >>= g = m >>= (\x -> f x >>= g)` (結合律)

## 演習

`src/Exercises/E05Monad.hs` に `MyMonad` 型クラスと `kleisliCompose` が定義済み。
具体的なインスタンスは E06 以降で実装する。
