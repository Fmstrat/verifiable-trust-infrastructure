FROM rust:1.95-trixie AS builder

ENV DEBIAN_FRONTEND=noninteractive

RUN \
    addgroup --system messagebus &&\
    apt update &&\
    apt install -y libdbus-1-dev pkg-config libpcsclite-dev npm

ADD . /build
WORKDIR /build
