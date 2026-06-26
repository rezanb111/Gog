FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    curl \
    tar \
    ca-certificates \
    iproute2 \
    procps \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ENV TOKEN=acyvmyzbdsbepnuqe3dcf512a4f006b1

RUN ARCH=$(uname -m) && \
    if [ "$ARCH" = "x86_64" ]; then \
        DOWNLOAD_URL="https://github.com/gaganode/gaganode_releases/releases/download/v0.0.3/gaganode-linux-amd64.tar.gz"; \
    elif [ "$ARCH" = "aarch64" ] || [ "$ARCH" = "arm64" ]; then \
        DOWNLOAD_URL="https://github.com/gaganode/gaganode_releases/releases/download/v0.0.3/gaganode-linux-arm64.tar.gz"; \
    else \
        DOWNLOAD_URL="https://github.com/gaganode/gaganode_releases/releases/download/v0.0.3/gaganode-linux-amd64.tar.gz"; \
    fi && \
    curl -L $DOWNLOAD_URL -o gaganode.tar.gz && \
    tar -xzf gaganode.tar.gz && \
    rm -f gaganode.tar.gz && \
    mv gaganode-linux-* gaganode_root

WORKDIR /app/gaganode_root

CMD ./gaganode config set --token=$TOKEN && ./apps/gaganode/gaganode
