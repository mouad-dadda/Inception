FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    redis-server

RUN sed -i 's/bind 127.0.0.1 -::1/bind 0.0.0.0/g' /etc/redis/redis.conf \
    && echo "maxmemory 256mb" >> /etc/redis/redis.conf \
    && echo "maxmemory-policy allkeys-lru" >> /etc/redis/redis.conf

ENTRYPOINT [ "redis-server" , "--protected-mode", "no" ]
