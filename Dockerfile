FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive
ARG HOST_UID=1000
ARG ASDF_VERSION=v0.14.1
ARG NODE_VERSION=20.11.1
ARG GO_VERSION=latest

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash \
        build-essential \
        ca-certificates \
        curl \
        dirmngr \
        git \
        gawk \
        gnupg \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --uid "${HOST_UID}" --create-home --shell /bin/bash codex \
    && mkdir -p /workspace \
    && chown -R codex:codex /workspace /home/codex

VOLUME ["/workspace"]
WORKDIR /workspace
USER codex

# Add asdf to PATH for all subsequent RUN commands
ENV PATH="/home/codex/.asdf/bin:/home/codex/.asdf/shims:${PATH}"
ENV ASDF_DIR="/home/codex/.asdf"

RUN git clone https://github.com/asdf-vm/asdf.git ~/.asdf --branch v0.15.0 

# Install Node.js 24.x
RUN asdf plugin add nodejs https://github.com/asdf-vm/asdf-nodejs.git && \
    asdf plugin update nodejs && \
    asdf install nodejs latest:24 && \
    asdf global nodejs latest:24 && \
    node -v && npm -v

# Install Codex CLI
RUN npm install -g @openai/codex && \
    codex --version

# Install Go (latest)
RUN asdf plugin add golang https://github.com/asdf-community/asdf-golang.git && \
    asdf install golang latest && \
    asdf global golang latest && \
    go version


CMD ["codex"]
