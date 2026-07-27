FROM debian:bookworm

RUN apt-get update &&  apt-get install -y \
    nginx

COPY portfolio/index.html /var/www/html/index.html

ENTRYPOINT [ "nginx" , "-g", "daemon off;"]
