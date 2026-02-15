# FoundryVTT v13 Docker Image

A lightweight, Alpine-based Docker image for running [Foundry Virtual Tabletop](https://foundryvtt.com/) version 13. The image uses a multi-stage build to keep the final container small and runs as a non-root user (`node`) for improved security.

## Environment Variables

| Variable | Default | Description |
|---|---|---|
| `FOUNDRY_VERSION` | `13` | Foundry VTT major version |
| `FOUNDRY_HOSTNAME` | `localhost` | Public hostname for Foundry |
| `FOUNDRY_PORT` | `30000` | Port Foundry listens on |
| `FOUNDRY_ROUTE_PREFIX` | *(empty)* | URL path prefix (e.g. `/foundry`) |
| `FOUNDRY_PROXY_SSL` | `false` | Set to `true` when behind an SSL-terminating reverse proxy |
| `FOUNDRY_PROXY_PORT` | `80` | Public-facing port of the reverse proxy |
| `FOUNDRY_DATAPATH` | `/data` | Path to persistent data directory inside the container |
| `FOUNDRY_IP_DISCOVERY` | `false` | Enable automatic public IP discovery |
| `FOUNDRY_LOCAL_HOSTNAME` | `0.0.0.0` | Local address Foundry binds to |
| `FOUNDRY_DEV_MODE` | `false` | Enable Foundry developer mode |
| `NODE_OPTIONS` | `--max-old-space-size=3072` | Node.js runtime options |

## Building Manually

You need a valid FoundryVTT download URL. You can obtain one from your [Foundry account page](https://foundryvtt.com/me/licenses).

### Docker

```bash
docker build \
  --build-arg FOUNDRY_ARCHIVE_URL="https://foundryvtt.s3.amazonaws.com/releases/..." \
  -t fvtt:13 .
```

### Docker Compose

```yaml
services:
  foundry:
    build:
      context: .
      args:
        FOUNDRY_ARCHIVE_URL: "https://foundryvtt.s3.amazonaws.com/releases/..."
    image: fvtt:13
    ports:
      - "30000:30000"
    volumes:
      - foundry_data:/data
    environment:
      FOUNDRY_HOSTNAME: "vtt.example.com"
      FOUNDRY_PROXY_SSL: "true"
      FOUNDRY_PROXY_PORT: "443"

volumes:
  foundry_data:
```

### Running the Image

```bash
docker run -d \
  --name foundry \
  -p 30000:30000 \
  -v foundry_data:/data \
  -e FOUNDRY_HOSTNAME="vtt.example.com" \
  fvtt:13
```

Persistent data (worlds, modules, systems, config) is stored in `/data`. Mount a volume there to preserve it across container restarts.

## Support the Project

If you find this project useful, consider supporting its development:

### Crypto

| Currency | Address |
|---|---|
| USDT (TRC-20) | `TNxe6EU5KvWdY9BVSkVVzMDexAvEmnxGa8` |
| LTC | `ltc1qac3x0rfh6py309apjlztzrmr2rdv0jmu9dytex` |
| XRP | `r5PndTRbYoCovfHoEyKd4t6cPct4GKhsS` |

### Patreon

- [Patreon](https://www.patreon.com/ShiranuiYami/)
