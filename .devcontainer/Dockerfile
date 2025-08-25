FROM debian:bookworm-slim

# Install development dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    gdb \
    valgrind \
    libssl-dev \
    zlib1g-dev \
    libssl3 \
    zlib1g \
    openssh-client \
    nano \
    vim \
    less \
    curl \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user
RUN echo '%sudo ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Set up the build environment
ENV CC=/usr/bin/gcc
ENV CXX=/usr/bin/g++

# Create build scripts directory
RUN mkdir -p /usr/local/bin/scripts