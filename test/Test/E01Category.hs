module Test.E01Category where

import Prelude
import Test.QuickCheck

import Exercises.E01Category

prop_identity :: Property
prop_identity = property $ \(x :: Int) ->
  identity x == x

prop_compose :: Property
prop_compose = property $ \(x :: Int) ->
  let f = (+1)
      g = (*2)
  in compose g f x == g (f x)

prop_compose_assoc :: Property
prop_compose_assoc = property $ \(x :: Int) ->
  let f = (+1)
      g = (*2)
      h = subtract 3
  in compose h (compose g f) x == compose (compose h g) f x

prop_left_identity :: Property
prop_left_identity = property $ \(x :: Int) ->
  let f = (+1)
  in compose f identity x == f x

prop_right_identity :: Property
prop_right_identity = property $ \(x :: Int) ->
  let f = (+1)
  in compose identity f x == f x

prop_andThen :: Property
prop_andThen = property $ \(x :: Int) ->
  let f = (+1)
      g = (*2)
  in andThen f g x == compose g f x
