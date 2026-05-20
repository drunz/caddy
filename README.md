# caddy

Custom Caddy Docker image built with [xcaddy](https://github.com/caddyserver/xcaddy), bundling:

- [`caddy-dns/cloudflare`](https://github.com/caddy-dns/cloudflare) — Cloudflare DNS-01 ACME challenge provider
- [`lucaslorentz/caddy-docker-proxy`](https://github.com/lucaslorentz/caddy-docker-proxy) — generate Caddy config from Docker container labels

Images are published to `ghcr.io/<owner>/<repo>` via GitHub Actions.

## Build locally

```sh
docker build -t caddy-custom .
docker run --rm caddy-custom caddy list-modules | grep -E 'cloudflare|docker'
```

## Override Caddy version

```sh
docker build --build-arg CADDY_VERSION=2.10.0 -t caddy-custom .
```

## Example docker-compose

```yaml
services:
  caddy:
    image: ghcr.io/OWNER/REPO:latest
    ports:
      - "80:80"
      - "443:443"
    environment:
      CADDY_INGRESS_NETWORKS: caddy
      CLOUDFLARE_API_TOKEN: ${CLOUDFLARE_API_TOKEN}
    volumes:
      - /var/run/docker.sock:/var/run/docker.sock
      - caddy_data:/data
    networks:
      - caddy

  whoami:
    image: traefik/whoami
    networks:
      - caddy
    labels:
      caddy: whoami.example.com
      caddy.reverse_proxy: "{{upstreams 80}}"
      caddy.tls.dns: "cloudflare {env.CLOUDFLARE_API_TOKEN}"

networks:
  caddy:
    name: caddy

volumes:
  caddy_data:
```
