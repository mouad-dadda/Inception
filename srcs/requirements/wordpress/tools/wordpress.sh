#!/bin/bash
set -e

mkdir -p /run/php
chown -R www-data:www-data /run/php

echo "WordPress: Checking MariaDB connection..."
while ! mariadb -h mariadb -u "${DB_USER}" -p"${DB_PASSWORD}" "${DB_DATABASE}" &>/dev/null; do
    sleep 2
done


if [ -f ./wp-config.php ]; then
    echo "WordPress is already installed."
else
    echo "Downloading WordPress..."
    wp-cli core download --allow-root

    echo "Creating wp-config.php..."
    wp-cli config create \
        --dbname="${DB_DATABASE}" \
        --dbuser="${DB_USER}" \
        --dbpass="${DB_PASSWORD}" \
        --dbhost=mariadb:3306 \
        --allow-root

    echo "Installing WordPress core instance..."
    wp-cli core install \
        --url="${DOMAIN_NAME}" \
        --title="${WP_TITLE}" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}" \
        --allow-root

    echo "Creating the regular secondary application user account..."
    wp-cli user create \
        "${WP_USER}" \
        "${WP_USER_EMAIL}" \
        --role=author \
        --user_pass="${WP_USER_PASSWORD}" \
        --allow-root

    echo "Configuring Redis cache..."
    wp-cli config set WP_REDIS_HOST redis  --allow-root
    wp-cli config set WP_REDIS_PORT 6379 --raw  --allow-root

    echo "Installing and enabling Redis plugin..."
    wp-cli plugin install redis-cache --activate  --allow-root
    wp-cli redis enable  --allow-root
fi


chown -R www-data:www-data /var/www/html

echo "WordPress: Starting PHP-FPM daemon."
exec /usr/sbin/php-fpm8.2 -F
