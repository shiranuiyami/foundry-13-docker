FROM alpine:3.19 AS builder

ARG FOUNDRY_ARCHIVE_URL

RUN apk add --no-cache \
    curl \
    unzip

RUN if [ -z "${FOUNDRY_ARCHIVE_URL}" ]; then \
        echo "ERROR: FOUNDRY_ARCHIVE_URL build argument required but not provided" >&2; \
        exit 1; \
    fi && \
    curl -Ls -o /tmp/foundry.zip "${FOUNDRY_ARCHIVE_URL}" && \
    unzip -q /tmp/foundry.zip -d /foundry && \
    rm /tmp/foundry.zip

FROM node:20-alpine

LABEL maintainer="shiranuiyami@voidsmiths.dev"
LABEL version="13"
LABEL description="FoundryVTT v13 image"

RUN apk add --no-cache \
    bash \
    shadow \
    libstdc++

COPY --from=builder --chown=node:node /foundry /foundry

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /data

USER node

ENV FOUNDRY_VERSION=13 \
    FOUNDRY_ROUTE_PREFIX="" \
    FOUNDRY_HOSTNAME="localhost" \
    FOUNDRY_PROXY_SSL=false \
    FOUNDRY_PROXY_PORT=80 \
    FOUNDRY_PORT=30000 \
    FOUNDRY_DATAPATH="/data" \
    FOUNDRY_IP_DISCOVERY=false \
    FOUNDRY_LOCAL_HOSTNAME="0.0.0.0" \
    NODE_OPTIONS="--max-old-space-size=3072" \
    FOUNDRY_DEV_MODE=false

EXPOSE 30000

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]