ARG CADDY_VERSION=2.11.3

FROM caddy:${CADDY_VERSION}-builder AS builder

ENV GOTOOLCHAIN=auto

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2

FROM caddy:${CADDY_VERSION}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

CMD ["caddy", "docker-proxy"]
