_This project has been created as part of the 42 curriculum by mdadda._

# Inception - Multi-Container Infrastructure

A fully automated, system-isolated web infrastructure engineered using Docker and Docker Compose. This project focuses on virtualization, network isolation, security, and infrastructure-as-code principles.

---

## Description

The goal of this project is to build a secure, multi-container system architecture on a single host machine running Debian. The core infrastructure consists of an Nginx TLS reverse-proxy gateway, a WordPress application driven by PHP-FPM, a MariaDB relational database, and bonus services including Portainer (admin UI), Adminer (database management), an isolated FTP server, Redis object cache, and a static webpage container.

### Design Choices & Structural Overview

Every single microservice runs within its own dedicated container process, completely decoupled from the host operating system. The system uses a **Single Entry Point Strategy**: only the Nginx container exposes public ports (`443`) to the host. No backend container exposes ports externally. All cross-service data exchanges travel securely across an isolated, dedicated internal Docker network bridge (`42network`).

Below are the foundational architectural comparisons explained simply to justify our structural choices:

### Virtual Machines vs Docker Containers

- **Virtual Machines (VMs):** A VM virtualizes actual physical hardware using a Hypervisor. It forces you to install a full, heavy guest operating system (like another copy of Ubuntu) just to run one app. This wastes huge amounts of disk space and memory, and takes minutes to boot.
- **Docker Containers:** A container does **not** install a new operating system. Instead, it runs as a native, isolated process directly on your host machine's Linux kernel. It tricks the application into thinking it is on a separate machine using Linux Kernel features.
- **Our Choice:** We chose **Docker Containers** because they boot in milliseconds, use virtually zero extra RAM, and require megabytes of disk space instead of gigabytes.

### Secrets vs Environment Variables

- **Docker Secrets:** These are high-security, in-memory temporary files (`/run/secrets/`) that are never saved to disk or baked into container images.
- **Environment Variables (`.env`):** These are plaintext strings configured at application launch. They are straightforward to manage but visible in raw process trees and configuration inspect dumps.
- **Our Choice:** We utilized a local un-tracked **`.env` configuration file** to initialize our passwords, titles, and domain setups dynamically. This keeps the configuration process extremely straightforward and centralized for our deployment.

### Docker Network vs Host Network

- **Host Network:** Tells the containers to bypass virtual networking and attach directly to your real computer’s network ports. This creates dangerous port conflicts and allows backend containers to be exposed to the outside world.
- **Docker Bridge Network:** Creates a private, software-defined internal switch managed entirely by Docker. Containers inside can talk to each other using their service names as hostnames (e.g., `http://adminer:8080`), but they remain completely invisible to anyone outside the computer.
- **Our Choice:** We deployed a custom bridge network (`42network`) to isolate our databases completely and leave Nginx as our sole secure firewall gateway.

### Docker Volumes vs Bind Mounts

- **Docker Named Volumes:** Storage spaces fully managed and isolated by the Docker engine. Docker decides exactly where the files are stored on disk.
- **Bind Mounts:** Direct connections between a folder inside the container and an exact, absolute path on your host machine (like `/home/mdadda/data/wordpress`).
- **Our Choice:** We chose **Bind Mounts** for WordPress and MariaDB so that we can easily inspect, back up, and maintain persistent website data directly from our host terminal. We used a **Named Volume** for Portainer (`portainer_data`) because Docker can manage its internal dashboard state automatically without host intervention.

---

## Instructions

### Prerequisites

- Operating System: Linux (Debian/Fedora/Ubuntu) or Windows Subsystem for Linux (WSL 2)
- Dependencies: `docker` (Engine v20.10+), `docker compose`, and GNU `make`.

### Environment Configuration Setup

Before building the stack, you must have a valid configuration file named **`.env`** situated in the `srcs/` directory. This file supplies the critical configuration credentials for deployment:

```env
DOMAIN_NAME=mdadda.42.fr
WP_TITLE=Inception

# Database Configuration credentials
MYSQL_DATABASE=inception_db
MYSQL_USER=wp_user
MYSQL_PASSWORD=wp_secure_password
MYSQL_ROOT_PASSWORD=db_root_secure_password

# WordPress Admin & User credentials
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

### Compilation & Execution Commands

**Build and Start Infrastructure:**

```bash
make
```

**View Infrastructure Status:**

```bash
docker compose -f srcs/docker-compose.yml ps
```

**Stream Live Logs:**

```bash
make logs
```

**Gracefully Stop Services:**

```bash
make down
```

## Resources

### Documentation & Reference materials

- <https://docs.docker.com/>
- <https://docs.nginx.com/nginx/admin-guide/web-server/reverse-proxy/>
- <https://www.php.net/manual/en/install.fpm.configuration.php>
- <http://vsftpd.beasts.org/vsftpd_conf.html>

### AI Usage Declaration

AI was used for:

- help debugging problems .

- Understanding Core docker Concepts: 
