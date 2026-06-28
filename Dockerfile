ARG RUNNER_VERSION=2.335.1
FROM ghcr.io/actions/actions-runner:${RUNNER_VERSION}

ARG RUNNER_VERSION
LABEL org.opencontainers.image.base.name="ghcr.io/actions/actions-runner" \
      org.opencontainers.image.base.version="${RUNNER_VERSION}"

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        pkg-config \
    && mkdir -p /usr/share/dotnet \
    && chown -R runner:runner /usr/share/dotnet \
    && rm -rf /var/lib/apt/lists/*

ENV DOTNET_INSTALL_DIR=/usr/share/dotnet
ENV PATH="${DOTNET_INSTALL_DIR}:${PATH}"

USER runner
