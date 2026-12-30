FROM golang:1-alpine3.25 AS builder

RUN apk add --no-cache git ca-certificates build-base su-exec olm-dev

COPY . /build
WORKDIR /build
ENV GOEXPERIMENT=jsonv2
RUN ./build.sh && cp mautrix-discord /usr/bin/mautrix-discord

FROM alpine:3.25

LABEL org.opencontainers.image.source="https://github.com/vmd1/discord" \
      org.opencontainers.image.licenses="AGPL-3.0-or-later"

ENV UID=1337 \
    GID=1337

RUN apk add --no-cache ffmpeg su-exec ca-certificates olm bash jq curl yq-go lottieconverter

COPY --from=builder /usr/bin/mautrix-discord /usr/bin/mautrix-discord
COPY --from=builder /build/docker-run.sh /docker-run.sh
VOLUME /data

CMD ["/docker-run.sh"]
