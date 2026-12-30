#!/usr/bin/env bash
set -euo pipefail

# Helm: official install script, verifies its own checksum. The version is
# pinned (and bumped by Renovate, held to v4 in renovate.json) rather than
# looked up from the GitHub API at build time: unauthenticated API calls from
# shared CI runners hit the 60/hour rate limit and fail the build with a 403.
# With DESIRED_VERSION set, the install script makes no API call either.
# renovate: datasource=github-releases depName=helm/helm
HELM_VERSION=v4.3.3
curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
    https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 \
    | DESIRED_VERSION="${HELM_VERSION}" bash
helm version

# renovate: datasource=github-releases depName=norwoodj/helm-docs
HELM_DOCS_VERSION=v1.16.1
GOBIN=/usr/local/bin go install github.com/norwoodj/helm-docs/cmd/helm-docs@${HELM_DOCS_VERSION}
rm -rf /root/go /root/.cache/go-build
