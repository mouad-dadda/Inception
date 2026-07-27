FROM debian:bookworm

RUN apt-get update && apt-get install -y curl tar

RUN curl -L https://github.com/portainer/portainer/releases/download/2.21.5/portainer-2.21.5-linux-amd64.tar.gz | tar -xzf -

RUN mkdir -p /data

ENTRYPOINT ["/portainer/portainer"]
