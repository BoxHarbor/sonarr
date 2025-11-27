# BoxHarbor Sonarr Image - Multi-Architecture avec support RISC-V
FROM ghcr.io/boxharbor/baseimage-alpine:latest

# Build arguments
ARG BUILD_DATE
ARG VERSION
ARG VCS_REF
ARG SONARR_VERSION=4.0.16.2944
ARG TARGETPLATFORM
ARG BUILDPLATFORM

# Labels
LABEL org.opencontainers.image.created="${BUILD_DATE}" \
  org.opencontainers.image.title="BoxHarbor Sonarr" \
  org.opencontainers.image.description="Lightweight, rootless-compatible Sonarr image" \
  org.opencontainers.image.url="https://github.com/BoxHarbor/sonarr" \
  org.opencontainers.image.source="https://github.com/BoxHarbor/sonarr" \
  org.opencontainers.image.version="${VERSION}" \
  org.opencontainers.image.revision="${VCS_REF}" \
  org.opencontainers.image.vendor="BoxHarbor" \
  org.opencontainers.image.licenses="GPL-3.0" \
  maintainer="BoxHarbor Team"

# Install runtime dependencies
RUN apk add --no-cache \
  bash \
  curl \
  sqlite \
  wget \
  tar \
  file \
  libstdc++ \
  sqlite-libs \
  libgcc \
  icu-libs \
  && rm -rf /var/cache/apk/* /tmp/*

# Copy installation script
COPY scripts/install-sonarr.sh /tmp/install-sonarr.sh
RUN chmod +x /tmp/install-sonarr.sh

# Install Sonarr using the script
RUN SONARR_VERSION="${SONARR_VERSION}" \
  TARGETPLATFORM="${TARGETPLATFORM}" \
  /tmp/install-sonarr.sh && \
  rm -f /tmp/install-sonarr.sh

# Copy default configurations
COPY rootfs/ /

# Expose non-privileged HTTP port
EXPOSE 8989

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
  CMD curl --fail http://localhost:8989/

# Use base image init
CMD []