#!/bin/bash

set -e 


mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld
chown -R mysql:mysql /var/lib/mysql


if [ ! -d "/var/lib/mysql/${DB_DATABASE}" ]; then

  echo "MariaDB: Initializing base system tables."
  mysql_install_db

  echo "MariaDB: Starting temporary background engine to configure users."
  mysqld_safe &

  sleep 5

  echo "MariaDB: Setting up credentials and user privileges."

  mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';"

  mysql -u root -p"${DB_ROOT_PASSWORD}" -e "CREATE DATABASE IF NOT EXISTS \`${DB_DATABASE}\`;"

  mysql -u root -p"${DB_ROOT_PASSWORD}" -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';"

  mysql -u root -p"${DB_ROOT_PASSWORD}" -e "GRANT ALL PRIVILEGES ON \`${DB_DATABASE}\`.* TO '${DB_USER}'@'%';"

  mysql -u root -p"${DB_ROOT_PASSWORD}" -e "FLUSH PRIVILEGES;"

  echo "MariaDB: Shutting down temporary background configuration engine."
  
  mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown

  echo "MariaDB: Initial database structure configuration complete."
 
fi;

exec mysqld_safe
