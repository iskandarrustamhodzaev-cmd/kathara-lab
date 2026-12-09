FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    freeradius \
    freeradius-mysql \
    freeradius-utils \
    openssl \
    mariadb-server \
    iproute2 \
    iputils-ping \
    netcat-openbsd \
    procps \
    bash \
    ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /shared /tmp/log /var/log

CMD ["/bin/bash"]
