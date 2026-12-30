FROM ubuntu:26.04

# System libraries for building krABMaga and its examples (with visualization)
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl \
 build-essential pkg-config libfontconfig1-dev \
 libwayland-dev libasound2-dev libudev-dev \
 libx11-6 libxcursor1 libx11-xcb1 libxi6 libxkbcommon-x11-0 \
 mesa-vulkan-drivers \
 && rm -rf /var/lib/apt/lists/*

# Rust installation
ENV PATH=/root/.cargo/bin:$PATH
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
