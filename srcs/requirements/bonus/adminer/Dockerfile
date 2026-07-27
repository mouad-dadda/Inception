FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    php8.2 php8.2-mysql wget

WORKDIR /var/www/html

RUN wget -O index.php https://github.com/vrana/adminer/releases/download/v4.8.1/adminer-4.8.1.php

ENTRYPOINT ["php", "-S", "0.0.0.0:8080"]
