data Age a = Old a | New a deriving (Show)

instance Functor Age where
  fmap :: (a -> b) -> Age a -> Age b
  fmap f (New x) = New (f x)
  fmap f (Old x) = Old (f x)
