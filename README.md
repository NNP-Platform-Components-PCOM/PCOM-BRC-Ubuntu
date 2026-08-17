# PCOM - BRC - Ubuntu

**Base Runtime Component: Ubuntu** — a minimal, fully-patched Ubuntu base image
for the Nubo Native Platform (NNP). It is the common ancestor for the other NNP
runtime images (Nginx, OpenJDK, Node.js, Python, ...).

## Image

Published to GHCR on every push to `main`:

```
ghcr.io/nnp-platform-components-pcom/pcom-brc-ubuntu:22.04-v1
ghcr.io/nnp-platform-components-pcom/pcom-brc-ubuntu:latest
```

Multi-arch: `linux/amd64`, `linux/arm64`.

## Build locally

```bash
# Default: Ubuntu 22.04 LTS (Jammy)
docker build -t pcom-brc-ubuntu:22.04-v1 .

# A different release, e.g. 24.04 LTS (Noble)
docker build --build-arg os_ver=noble -t pcom-brc-ubuntu:noble .
```

## CI/CD

`.github/workflows/build.yml` is a thin caller for the shared
[`PCOM-CICD`](https://github.com/NNP-Platform-Components-PCOM/PCOM-CICD)
reusable pipeline. It runs on push, PR, weekly schedule, and manual dispatch,
and the shared pipeline:

1. Builds the multi-arch image with Buildx.
2. Publishes to **GHCR** with SBOM + provenance attestations (non-PR events).
3. **Signs** the image with **cosign keyless** (GitHub OIDC — no private keys).
4. **Scans** with Trivy and Grype and uploads results to the repository
   **Security** tab (SARIF). Pull requests build and scan without publishing.
