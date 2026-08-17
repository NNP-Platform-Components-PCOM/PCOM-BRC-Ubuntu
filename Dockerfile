# syntax=docker/dockerfile:1.7
#
# PCOM - BRC - Ubuntu
# -------------------
# Minimal, fully-patched Ubuntu base image for the Nubo Native Platform (NNP)
# runtime components. It is the common ancestor for the higher-level runtime
# images (nginx, openjdk, nodejs, python, ...).
#
# Build (default = Ubuntu 22.04 LTS "Jammy Jellyfish"):
#   docker build -t pcom-brc-ubuntu:22.04-v1 .
#
# Build another release, e.g. 24.04 LTS "Noble Numbat":
#   docker build --build-arg os_ver=noble -t pcom-brc-ubuntu:noble .

# os_ver selects the upstream Ubuntu tag. Defaults to the 22.04 LTS release.
ARG os_ver=jammy

FROM ubuntu:${os_ver}

# --- OCI image metadata (populated by CI, overridable at build time) ---------
# image.source links the published GHCR package back to this repository.
ARG BUILD_DATE
ARG VCS_REF
ARG VERSION="22.04-v1"

LABEL org.opencontainers.image.title="pcom-brc-ubuntu" \
      org.opencontainers.image.description="Minimal, patched Ubuntu base image for NNP runtime components." \
      org.opencontainers.image.vendor="Nubo Native Platform" \
      org.opencontainers.image.source="https://github.com/NNP-Platform-Components-PCOM/PCOM-BRC-Ubuntu" \
      org.opencontainers.image.url="https://github.com/NNP-Platform-Components-PCOM/PCOM-BRC-Ubuntu" \
      org.opencontainers.image.base.name="docker.io/library/ubuntu:${os_ver}" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.revision="${VCS_REF}" \
      org.opencontainers.image.created="${BUILD_DATE}"

# Never prompt during apt operations inside the build.
ENV DEBIAN_FRONTEND=noninteractive

# Apply all outstanding security & maintenance updates, then purge apt
# metadata so the image stays small.
RUN apt-get update \
    && apt-get dist-upgrade -y \
    && rm -rf /var/lib/apt/lists/*

CMD ["/bin/bash"]
