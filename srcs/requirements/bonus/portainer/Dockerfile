FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Download Portainer
RUN curl -L https://github.com/portainer/portainer/releases/download/2.19.4/portainer-2.19.4-linux-amd64.tar.gz \
    | tar -xz -C /opt/

# Portainer uses 9443 (HTTPS UI)
EXPOSE 9443

# Persistent data directory
VOLUME /data

CMD ["/opt/portainer/portainer"]