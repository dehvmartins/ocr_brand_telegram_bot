# Use an official Elixir image as a builder
ARG ELIXIR_VERSION=1.18.4
ARG ERLANG_VERSION=27.3.4.3
ARG DEBIAN_VERSION=bullseye-20250908

FROM hexpm/elixir:${ELIXIR_VERSION}-erlang-${ERLANG_VERSION}-debian-${DEBIAN_VERSION} AS builder

# Install build tools
RUN apt-get update && apt-get install -y build-essential git \
    && apt-get clean && rm -f /var/lib/apt/lists/*_*

# Set the working directory
WORKDIR /app

# Set the mix environment to production
ENV MIX_ENV=prod

# Install Hex and Rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Copy mix files and fetch dependencies
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
RUN mix deps.compile

# Copy the rest of the application
COPY . .

# Compile the application
RUN mix compile

# Build assets
RUN mix assets.deploy

# Create the release
RUN mix release

# Use a slim Debian image for the final stage
FROM debian:${DEBIAN_VERSION}

# Install runtime dependencies
RUN apt-get update -y && apt-get install -y libssl-dev ncurses-dev openssl \
    && apt-get clean && rm -f /var/lib/apt/lists/*_*

# Set the working directory
WORKDIR /app

# Copy the compiled release from the builder stage
COPY --from=builder --chown=nobody:root /app/_build/prod/rel/ocr_brand_telegram_bot .

# Set user to nobody
USER nobody

# Expose the application port
EXPOSE 4000

# Define the command to run the application
CMD ["bin/ocr_brand_telegram_bot", "start"]
