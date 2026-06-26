FROM alpine:latest

RUN apk add --no-cache curl tar ca-certificates

WORKDIR /app

RUN ARCH=$(uname -m) && \
    if [ "$ARCH" = "x86_64" ]; then \
        DOWNLOAD_URL="https://assets.gaganode.com/gaganode_releases/gaganode/v0.0.1/gaganode-linux-amd64.tar.gz"; \
    elif [ "$ARCH" = "aarch64" ] || [ "$ARCH" = "arm64" ]; then \
        DOWNLOAD_URL="https://assets.gaganode.com/gaganode_releases/gaganode/v0.0.1/gaganode-linux-arm64.tar.gz"; \
    else \
        DOWNLOAD_URL="https://assets.gaganode.com/gaganode_releases/gaganode/v0.0.1/gaganode-linux-amd64.tar.gz"; \
    fi && \
    curl -k -L $DOWNLOAD_URL -o gaganode.tar.gz && \
    tar -xzf gaganode.tar.gz && \
    rm -f gaganode.tar.gz && \
    mv gaganode-*/* . && \
    rm -rf gaganode-*

ENV TOKEN=acyvmyzbdsbepnuqe3dcf512a4f006b1

CMD ./gaganode config set --token=$TOKEN && ./gaganode
