# Inception

Docker infrastructure with NGINX (TLS), WordPress and MariaDB, orchestrated with Docker Compose — 42 Inception project.

## Overview

This system administration project deploys a small infrastructure where each service runs in its own dedicated, custom-built Docker container. A WordPress website is served over HTTPS: NGINX acts as the TLS reverse proxy, WordPress runs on PHP-FPM, and MariaDB provides the database backend. All images are built from Debian bookworm.

## Features

- **NGINX** — reverse proxy with TLS (SSL), exposed on port 443 (host)
- **WordPress** — PHP-FPM application server, port 9000 (internal)
- **MariaDB** — relational database backend, port 3306 (internal)
- **Bonus services:** Redis cache (6379), Adminer database UI (8080), and an FTP service (21, 21100-21110)
- Dedicated Docker network and named volumes for persistent data
- Configuration through environment variables (`srcs/.env`)
- Makefile-driven lifecycle: build, start, stop, clean, and full cleanup

## Tech Stack

- Docker and Docker Compose
- NGINX (TLS), WordPress (PHP-FPM), MariaDB
- Redis, Adminer, FTP (bonus)
- Debian bookworm base images

## Build / Run

```bash
make            # create data directories, build images and start services
make build      # build images only
make up         # start services
make down       # stop and remove containers
make clean      # stop containers and remove volumes
make fclean     # full cleanup, including images
make re         # rebuild from scratch
```

Before the first run, review the settings in `srcs/.env` and make sure the domain name in `srcs/.env` and `srcs/requirements/nginx/conf/` matches your local hosts configuration.

## Project Structure

```text
.
├── Makefile
├── DEV_DOC.md
├── USER_DOC.md
└── srcs/
    ├── docker-compose.yml
    ├── .env
    └── requirements/
        ├── nginx/
        ├── wordpress/
        ├── mariadb/
        └── bonus/      # Redis, Adminer, FTP
```

## What I Learned

- Writing Dockerfiles and building custom images from a base OS
- Orchestrating multi-service stacks with Docker Compose, networks, and volumes
- Configuring NGINX as a TLS reverse proxy in front of PHP-FPM
- Managing secrets and configuration through environment variables

## Author

**Salaheddine Hali** — 1337 Coding School (42 Network)

- Portfolio: https://salaheddine-hali.pages.dev
- LinkedIn: https://www.linkedin.com/in/salaheddine-hali
