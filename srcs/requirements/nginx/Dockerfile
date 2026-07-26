FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    nginx openssl && \
    mkdir -p /etc/nginx/ssl

COPY  conf/nginx.conf /etc/nginx/nginx.conf

RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/inception.key \
    -out /etc/nginx/ssl/inception.crt \
    -subj "/CN=mdadda.42.fr"

ENTRYPOINT  [ "nginx" , "-g" ,"daemon off;" ]
