# User & Administrator Documentation

This guide explains how to operate, access, and manage the Inception server infrastructure. It is written for end-users and administrators who need to use the platforms without altering the underlying source code.

## 1. Provided Services

When you launch this project, the system automatically builds and connects the following platforms:

* **WordPress (The Website):** A ready-to-use content management system for publishing web pages.
* **MariaDB (The Database):** A secure, hidden database that stores all WordPress content and user accounts.
* **Nginx (The Web Server Gateway):** The security checkpoint. It encrypts all traffic using HTTPS and directs users to the correct website.
* **Portainer (Server Admin Panel):** A visual dashboard to monitor the health and status of the running server containers.
* **Adminer (Database Admin Panel):** A web-based interface to visually inspect and manage the database tables.
* **FTP Server:** A secure file transfer portal allowing administrators to upload themes or plugins directly to the server.
* **Redis (Cache):** A background memory tool that makes the WordPress website load much faster.

## 2. Starting and Stopping the Project

You can control the entire infrastructure from your terminal at the root of the project folder.

### To Start the Server

```bash
make
```

*This command automatically sets up storage folders, builds the infrastructure, and launches the services in the background.*

### To Stop the Server

```bash
make down
```

*This safely shuts down all services without deleting your website data or database records.*

## 3. Accessing the Website and Administration Panels

Before accessing the sites, an administrator must ensure the local machine knows how to find the domain. You must add the following entry to your `/etc/hosts` file:

```text
127.0.0.1 mdadda.42.fr
```

Once configured, open your web browser and navigate to these URLs:

* **Main Website:** `https://mdadda.42.fr`
* **WordPress Admin Dashboard:** `https://mdadda.42.fr/wp-admin`
* **Portainer Admin Panel:** `https://mdadda.42.fr/portainer/`
* **Adminer Database Panel:** `https://mdadda.42.fr/adminer/`

> **Note:** Your browser will display a "Potential Security Risk" or "Self-Signed Certificate" warning. This is expected in a local development environment. Click **Advanced** and accept the risk to continue.

## 4. Locating and Managing Credentials

All system passwords, database logins, and website administrator accounts are stored in one central configuration file.

* **Location:** `srcs/.env`
* **Managing credentials:** If you change any password or email address, edit the `.env` file **before** running `make`. If the infrastructure is already running, stop it, execute `make fclean`, update the `.env` file, and then rebuild the project.

## 5. Checking Service Health

To verify that all services are running correctly:

```bash
docker compose -f srcs/docker-compose.yml ps
```

This command prints all active containers. Every service should display **Up** in the **STATUS** column.

If a service is crashing or you want to monitor activity in real time, view the logs with:

```bash
make logs
```
