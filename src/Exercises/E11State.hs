-- | Exercise 11: State Monad
--
-- State s は「状態 s を読み書きする計算」を表すモナド。
--
-- 圏論的解釈:
--   State s は関手 T(A) = s → (s, A) に対応する。
--   これは Reader と Writer を合成したもの:
--     Reader s ∘ Writer s (のようなもの)
--   より正確には:
--     State s a = s -> (s, a)
--
--   随伴から見ると:
--     随伴 (- × s) ⊣ (s → -) から得られるモナドの合成。
--     T = (s → -) ∘ (- × s) = s → (s × -)
--
--   - η_A : A → (s → (s, A)) で η(a) = \s -> (s, a)  (状態を変えない)
--   - μ_A : (s → (s, s → (s, A))) → (s → (s, A))
--     μ(f) = \s -> let (s', g) = f s in g s'
--     (最初の計算で得た新状態を次の計算に渡す)
module Exercises.E11State where

import Prelude ()
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E04Applicative (MyApplicative(..))
import Exercises.E05Monad (MyMonad(..))

-- | State 型。s -> (s, a) の newtype ラッパー。
newtype State s a = State { runState :: s -> (s, a) }

instance MyFunctor (State s) where
  myFmap f (State sa) = State (\s ->
    let (s', a) = sa s
    in (s', f a))

instance MyApplicative (State s) where
  myPure a = State (\s -> (s, a))
  myAp (State sf) (State sx) = State (\s ->
    let (s', f) = sf s
        (s'', x) = sx s'
    in (s'', f x))

instance MyMonad (State s) where
  myBind (State sa) f = State (\s ->
    let (s', a) = sa s
    in runState (f a) s')

-- | 状態を取得する。
get :: State s s
get = State (\s -> (s, s))

-- | 状態を設定する。
put :: s -> State s ()
put s = State (\_ -> (s, ()))

-- | 状態を変更する。
modify :: (s -> s) -> State s ()
modify f = State (\s -> (f s, ()))
