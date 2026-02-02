FROM ubuntu:latest

ARG USERNAME=howard

RUN apt-get update && \
    apt-get install -y curl ca-certificates sudo && \
    rm -rf /var/lib/apt/lists/* && \
    curl -fsSL https://tailscale.com/install.sh | sh && \
    useradd -m -s /bin/bash ${USERNAME} && \
    echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME}
