FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

# Native musl toolchain. CC/CXX make CMake pick the Alpine GCC 14.2 compilers;
# TARGET_CXX satisfies the build script's musl guard and the link preflight.
ENV CC=gcc \
    CXX=g++ \
    TARGET_CXX=g++

RUN apk add --no-cache \
    bash \
    binutils \
    build-base \
    ca-certificates \
    cmake \
    curl \
    file \
    findutils \
    git \
    libstdc++-dev \
    linux-headers \
    make \
    patch \
    perl \
    pkgconf \
    py3-flatbuffers \
    py3-numpy \
    py3-packaging \
    py3-protobuf \
    python3 \
    tar \
    xz \
    zlib-dev \
    zstd

WORKDIR /src
