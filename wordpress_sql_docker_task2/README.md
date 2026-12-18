## AKASH SAHA

# WordPress and MySQL using Docker Compose

This repository contains a hands-on Docker Compose project that deploys a WordPress blogging platform integrated with a MySQL database. It demonstrates multi-container deployment, shared networking, environment variable configuration, persistent storage, and database connectivity.

## Prerequisites

- Docker Engine installed and running.
- Docker Compose installed.
- Linux VM, Docker host, or WSL environment.
- Basic familiarity with terminal commands.

## 1. Project Architecture

The application consists of two services:

- **WordPress:** Hosts the blogging platform and provides the web interface.
- **MySQL:** Stores WordPress data, including posts, users, and settings.

Both services communicate through a shared Docker bridge network named `wordpress_network`.

Two named volumes ensure data persistence:
- `wordpress_data`: Stores WordPress files.
- `db_data`: Stores MySQL database files.

## 2. Environment Configuration

Database credentials are maintained in a separate `.env` file:

- `MYSQL_DATABASE`: Database name.
- `MYSQL_USER`: Database username.
- `MYSQL_PASSWORD`: Database user password.
- `MYSQL_ROOT_PASSWORD`: MySQL root password.

The `.env` file is excluded from version control using `.gitignore` to prevent sensitive credentials from being exposed.

## 3. Deploy the Application

Start both containers using:

```bash
docker compose up -d
```

Verify running services:

```bash
docker compose ps
```

Check container logs:

```bash
docker compose logs
```

Open the WordPress application:

<http://localhost:8080>

Complete the WordPress installation and log in to the administration dashboard.

## 4. Database Connectivity and Persistence

WordPress connects to MySQL through the internal Docker network using `db:3306`.

A test blog post was created and published through the WordPress dashboard.

To verify persistence, stop the containers:

```bash
docker compose down
```

Start them again:

```bash
docker compose up -d
```

The previously published blog post remains available after restarting, confirming that named volumes preserve application and database data.

**Note:** Avoid `docker compose down -v`, as it removes the named volumes.

## 5. Security Measures

- Database credentials are stored in `.env`.
- `.env` is excluded from Git using `.gitignore`.
- MySQL port is not exposed to the host or internet.
- WordPress uses a dedicated database user.
- Strong database passwords and a non-default administrator username are used.
- Both services communicate through an isolated Docker network.

## 6. Screenshots

Screenshots documenting the deployment and verification process are available in the [`screenshots/`](screenshots/) directory.

| Screenshot | Description |
|---|---|
| [wordpress_blog.png](screenshots/wordpress_blog.png) | WordPress blog running in the browser. |
| [wordpress_admin.png](screenshots/wordpress_admin.png) | WordPress administrator login/dashboard. |
| [wordpress_dashboard.png](screenshots/wordpress_dashboard.png) | WordPress dashboard interface. |
| [wp_blogs.png](screenshots/wp_blogs.png) | Published blog posts. |
| [wp_down.png](screenshots/wp_down.png) | Container shutdown/testing evidence. |

## 7. Conclusion

Successfully deployed and integrated WordPress and MySQL using Docker Compose. Verified database connectivity, browser access, and data persistence across container restarts while implementing basic security practices and persistent storage.