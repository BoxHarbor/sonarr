# BoxHarbor - Sonarr

[![Docker Pulls](https://img.shields.io/docker/pulls/gaetanddr/sonarr)](https://hub.docker.com/r/gaetanddr/sonarr)
[![GitHub](https://img.shields.io/github/license/boxharbor/sonarr)](https://github.com/BoxHarbor/sonarr)

A lightweight, rootless-compatible Sonarr container based on BoxHarbor's Alpine base image.

## Features

- 🪶 **Lightweight**: Alpine-based
- 🔒 **Rootless Compatible**: Works with Podman and Docker rootless
- 📁 **Persistent Config**: Store configuration in `/var/lib/sonarr`
- 🌍 **Multi-arch**: Supports amd64, arm64
- 🔧 **Easy Customization**: Simple configuration management

## Quick Start

### Docker

```bash
docker run -d \
  --name sonarr \
  -p 8989:8989 \
  -v $(pwd)/config:/var/lib/sonarr \
  -e PUID=1000 \
  -e PGID=1000 \
  ghcr.io/boxharbor/sonarr:latest
```

### Podman (Rootless)

```bash
podman run -d \
  --name sonarr \
  -p 8989:8989 \
  -v $(pwd)/config:/var/lib/sonarr:Z \
  -e PUID=1000 \
  -e PGID=1000 \
  ghcr.io/boxharbor/sonarr:latest
```

### Docker Compose

```yaml
version: '3.8'

services:
  sonarr:
    image: ghcr.io/boxharbor/sonarr:latest
    container_name: sonarr
    ports:
      - "8989:8989"
    volumes:
      - ./config:/config
    environment:
      - PUID=1000
      - PGID=1000
      - TZ=Etc/UTC
    restart: unless-stopped
```

## Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `PUID` | `1000` | User ID for file permissions |
| `PGID` | `1000` | Group ID for file permissions |
| `TZ` | `UTC` | Timezone |

## Volumes

| Path | Description |
|------|-------------|
| `/config` | Sonarr configuration files |

## Ports

| Port | Description |
|------|-------------|
| `8989` | HTTP |

## Configuration

### First Run

On first run, default configuration files are created to `/var/lib/sonarr`.

## Troubleshooting

### Permission Denied

Ensure PUID/PGID match your host user:

```bash
id -u  # Get your UID
id -g  # Get your GID
```

Set these in your docker run command or compose file.

### Port Already in Use

Change the host port:

```bash
docker run -d -p 9090:8989 ghcr.io/boxharbor/sonarr:latest
```

### Configuration Errors

Check logs:

```bash
docker logs sonarr
# or
podman logs sonarr
```

## Building from Source

```bash
git clone https://github.com/BoxHarbor/sonarr.git
cd sonarr
docker build -t boxharbor/sonarr:latest .
```

## Contributing

Contributions are welcome! Please read our [Contributing Guidelines](CONTRIBUTING.md) before submitting PRs.

## License

GPL-3.0 License - see [LICENSE](LICENSE) file for details.

## Support

- 💬 GitHub Issues: [Report bugs or request features](https://github.com/BoxHarbor/sonarr/issues)
- 📖 Base Image: [BoxHarbor baseimage-alpine](https://github.com/BoxHarbor/baseimage-alpine)

---

Built with ❤️ by the BoxHarbor team