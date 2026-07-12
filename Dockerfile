FROM rust:1.95-trixie AS builder

ENV DEBIAN_FRONTEND=noninteractive

RUN \
    addgroup --system messagebus &&\
    apt update &&\
    apt install -y libdbus-1-dev pkg-config libpcsclite-dev npm

ADD . /build
WORKDIR /build

# Cache a build layer for downloads
RUN cargo fetch
RUN cargo build --workspace

# Create the actual image
FROM debian:trixie-slim
ARG DEBIAN_FRONTEND=noninteractive
RUN \
    apt-get update &&\
    apt-get install -y ca-certificates libpcsclite1 libdbus-1-3 &&\
    apt-get clean &&\
    rm -rf /var/lib/apt/lists/*
ARG APP="vta"
COPY --from=builder /build/target/debug/${APP} /app-entrypoint
WORKDIR /data
ENTRYPOINT ["/app-entrypoint"]
CMD ["--config", "/data/config.toml"]
