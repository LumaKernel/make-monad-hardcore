module Test.E13MonadTransformer where

import Prelude
import Test.QuickCheck

import Exercises.E06Identity (Identity(..))
import Exercises.E13MonadTransformer
import Exercises.E02Functor (MyFunctor(..))
import Exercises.E05Monad (MyMonad(..))

-- Eq/Show for MyMaybe (E13's local copy)
instance (Eq a) => Eq (MyMaybe a) where
  MyNothing == MyNothing = True
  MyJust x  == MyJust y  = x == y
  _         == _         = False

instance (Show a) => Show (MyMaybe a) where
  show MyNothing  = "MyNothing"
  show (MyJust x) = "MyJust " ++ show x

-- ================================================================
-- MaybeT Identity tests
-- ================================================================

newtype MaybeTId a = MaybeTId { unMaybeTId :: MaybeT Identity a }

runMTI :: MaybeTId a -> MyMaybe a
runMTI = runIdentity . runMaybeT . unMaybeTId

instance (Arbitrary a) => Arbitrary (MaybeTId a) where
  arbitrary = oneof
    [ pure (MaybeTId (MaybeT (Identity MyNothing)))
    , (\x -> MaybeTId (MaybeT (Identity (MyJust x)))) <$> arbitrary
    ]

instance (Show a) => Show (MaybeTId a) where
  show m = "MaybeTId " ++ show (runMTI m)

prop_maybet_functor_id :: Property
prop_maybet_functor_id = property $ \(m :: MaybeTId Int) ->
  runMTI (MaybeTId (myFmap id (unMaybeTId m))) == runMTI m

prop_maybet_monad_left_id :: Property
prop_maybet_monad_left_id = property $ \(a :: Int) ->
  let f x = MaybeT (Identity (if x > 0 then MyJust (x * 2) else MyNothing))
  in runMTI (MaybeTId (myBind (myReturn a) f)) == runMTI (MaybeTId (f a))

prop_maybet_monad_right_id :: Property
prop_maybet_monad_right_id = property $ \(m :: MaybeTId Int) ->
  runMTI (MaybeTId (myBind (unMaybeTId m) myReturn)) == runMTI m

prop_maybet_monad_assoc :: Property
prop_maybet_monad_assoc = property $ \(m :: MaybeTId Int) ->
  let f x = MaybeT (Identity (if x > 0 then MyJust (x + 1) else MyNothing))
      g x = MaybeT (Identity (if x < 100 then MyJust (x * 2) else MyNothing))
  in runMTI (MaybeTId (myBind (myBind (unMaybeTId m) f) g))
     == runMTI (MaybeTId (myBind (unMaybeTId m) (\x -> myBind (f x) g)))

-- ================================================================
-- ReaderT Identity tests
-- ================================================================

prop_readert_monad_left_id :: Property
prop_readert_monad_left_id = property $ \(a :: Int) (env :: Int) ->
  let f x = ReaderT (\r -> Identity (x + r))
  in runIdentity (runReaderT (myBind (myReturn a) f) env)
     == runIdentity (runReaderT (f a) env)

prop_readert_monad_right_id :: Property
prop_readert_monad_right_id = property $ \(env :: Int) ->
  let m = ReaderT (\r -> Identity (r + 1)) :: ReaderT Int Identity Int
  in runIdentity (runReaderT (myBind m myReturn) env)
     == runIdentity (runReaderT m env)

prop_readert_monad_assoc :: Property
prop_readert_monad_assoc = property $ \(env :: Int) ->
  let m = ReaderT (\r -> Identity r) :: ReaderT Int Identity Int
      f x = ReaderT (\r -> Identity (x + r))
      g x = ReaderT (\r -> Identity (x * r))
  in runIdentity (runReaderT (myBind (myBind m f) g) env)
     == runIdentity (runReaderT (myBind m (\x -> myBind (f x) g)) env)

prop_readert_askT :: Property
prop_readert_askT = property $ \(env :: Int) ->
  runIdentity (runReaderT (askT :: ReaderT Int Identity Int) env) == env
