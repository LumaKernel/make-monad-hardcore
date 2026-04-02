FROM haskell:9.6

WORKDIR /workspace

COPY make-monad-hardcore.cabal ./
RUN cabal update && cabal build --enable-tests --only-dependencies

COPY . .
RUN cabal build --enable-tests
