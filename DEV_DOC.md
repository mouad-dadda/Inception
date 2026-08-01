# Developer Documentation

This document explains how to configure, build, manage, and debug the Inception infrastructure. It is designed for developers who need to set up the environment from scratch and understand the underlying data architecture.

## 1. Setting Up the Environment (From Scratch)

### Prerequisites

Before beginning, ensure the host machine has the following installed:

* A Linux environment (Debian, Ubuntu, Fedora) or WSL2.
* `docker` (Docker Engine)
* `docker compose` (V2 plugin)
* `make`

### Domain Name Configuration

The Nginx router expects traffic to come from your specific 42 domain.

1. Open your hosts file with elevated privileges:

```bash
sudo vim /etc/hosts
```

2. Add the following entry:

```text
127.0.0.1 mdadda.42.fr
```

### Configuration Files and Secrets

This project does not use Docker Secrets (`.txt` files). Instead, all credentials and configurations are centralized in a single environment file.

Create a file named **`.env`** inside the `srcs/` directory:

```env
DOMAIN_NAME=mdadda.42.fr
WP_TITLE=Inception

# MariaDB Credentials
MYSQL_DATABASE=inception_db
MYSQL_USER=wp_user
MYSQL_PASSWORD=wp_secure_password
MYSQL_ROOT_PASSWORD=db_root_secure_password

# WordPress Credentials
WP_ADMIN_USER=admin_login
WP_ADMIN_PASSWORD=admin_secure_password
WP_ADMIN_EMAIL=admin@student.42.fr

WP_USER=regular_login
WP_USER_PASSWORD=regular_secure_password
WP_USER_EMAIL=user@student.42.fr

# FTP Credentials
FTP_USER=ftp_login
FTP_PWD=ftp_secure_password
```

## 2. Build and Launch the Project

The entire build process is automated using the Makefile located at the root of the repository.

### Build and start

```bash
make
```

Behind the scenes, this executes a setup rule to create the required host folders (`/home/mdadda/data/...`) and then runs:

```bash
docker compose -f srcs/docker-compose.yml up -d --build
```

### Gracefully stop

```bash
make down
```

## 3. Container & Volume Management Commands

### List running containers

```bash
docker compose -f srcs/docker-compose.yml ps
```

### View live logs

```bash
make logs
```

Or view a specific container:

```bash
docker logs <container_name>
```

### Open a shell inside a container

```bash
docker exec -it <container_name> /bin/bash
```

Example:

```bash
docker exec -it wordpress /bin/bash
```

### List Docker volumes

```bash
docker volume ls
```

## 4. Data Storage and Persistence

Containers are ephemeral, so important data is stored permanently on the host machine.

### Storage Locations

* **WordPress Data (PHP files, uploads, themes):**
  `/home/mdadda/data/wordpress`

* **MariaDB Database Files:**
  `/home/mdadda/data/mariadb`

### Persistence Strategy

To comply with the project requirements while keeping `docker-compose.yml` clean, the project uses **local named volumes with bind options**.

Example:

```yaml
volumes:
  wordpress_data:
    driver: local
    driver_opts:
      type: none
      device: /home/mdadda/data/wordpress
      o: bind
```

### How It Works

Docker Compose manages the volume as a named volume (`wordpress_data`), making it easy to share between the **Nginx**, **WordPress**, and **FTP** containers.

The `driver_opts` configuration binds the volume directly to the absolute host path (`/home/mdadda/data/wordpress`). As a result, even if every container is removed and rebuilt, the application data remains safely stored on the host machine.
