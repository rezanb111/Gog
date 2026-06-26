FROM golang:1.21-alpine AS builder

RUN apk add --no-cache git make

WORKDIR /src

RUN git clone https://github.com/gaganode/gaganode.git .

RUN make

FROM alpine:latest

RUN apk add --no-cache ca-certificates libc6-compat iproute2 procps

WORKDIR /app

COPY --from=builder /src/build /app/build

ENV TOKEN=acyvmyzbdsbepnuqe3dcf512a4f006b1

WORKDIR /app/build

CMD ./gaganode config set --token=$TOKEN && ./apps/gaganode/gaganode
