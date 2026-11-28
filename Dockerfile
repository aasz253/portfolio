# syntax=docker/dockerfile:1

# Immutable Hex image matching the app's Elixir 1.20.5 / OTP 29 toolchain.
FROM hexpm/elixir:1.20.5-erlang-29.1.3-alpine-3.22.8 AS build

ENV MIX_ENV=prod

RUN apk add --no-cache build-base git \
  && mix local.hex --force \
  && mix local.rebar --force

WORKDIR /app

# Fetch dependencies first so Docker can cache this layer.
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod

COPY config ./config
RUN mix deps.compile

COPY lib ./lib
COPY priv ./priv
COPY assets ./assets

# Builds JS with esbuild and digests static files from priv/static/css.
RUN mix assets.deploy \
  && mix compile \
  && mix release --overwrite

# The release contains the app, its config and the BEAM runtime libraries.
FROM hexpm/elixir:1.20.5-erlang-29.1.3-alpine-3.22.8 AS runtime

WORKDIR /app
COPY --from=build /app/_build/prod/rel/portfolio ./rel

ENV MIX_ENV=prod \
    PHX_SERVER=true \
    PORT=80

EXPOSE 80

CMD ["./rel/bin/portfolio", "start"]
