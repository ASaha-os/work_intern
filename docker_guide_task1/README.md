## AKASH SAHA

# Docker basics: images, containers, and volumes

This repository contains a repeatable, hands-on Docker walkthrough. It covers installing or checking Docker, running a test container, inspecting an image and containers, publishing a port, passing an environment variable, and verifying that a named volume keeps data after its writer container is removed.

> Run these exercises only in your own local environment, such as Docker Desktop, a Linux VM, or a WSL environment. Do not run them on a Glynac server or any other shared/production server.

## Prerequisites

- Docker Engine or Docker Desktop with the Linux container engine running.
- A terminal with the Docker CLI.
- For the Ubuntu installation steps, a user account with `sudo` privileges.

If Docker is not installed, follow [the Ubuntu installation guide](docker_guide_task1/docker_installation.md). On Docker Desktop or WSL, start Docker Desktop and skip the Linux package installation.

## 1. Check Docker and run a test container

Check that the client can reach the Docker engine:

```bash
docker version
```

Run Docker's small verification image:

```bash
docker run --rm hello-world
```

The output should include `Hello from Docker!`. Docker downloads the image if needed, creates and starts a container from it, prints the message, then `--rm` removes the stopped container. The downloaded image remains available locally.

## 2. Pull an image and run a web container

Pull the Nginx image before creating a container:

```bash
docker pull nginx:alpine
```

Start Nginx in the background and map port 8080 on your computer to port 80 in the container:

```bash
docker run --detach --name docker-guide-nginx --publish 8080:80 nginx:alpine
```

Open <http://localhost:8080>. The repository includes an example of the expected Nginx welcome page at [nginx_server.png](docker_guide_task1/screenshots/nginx_server.png).

List running containers and inspect the port mapping:

```bash
docker ps
docker inspect --format='{{json .NetworkSettings.Ports}}' docker-guide-nginx
```
Screenshot present : */screenshots/docker_list_containers.png*

Docker logs show the container's output:

```bash
docker logs docker-guide-nginx
```
Screenshot present : */screenshots/docker_logs.png*


`docker ps` should list `docker-guide-nginx` with a port mapping similar to `0.0.0.0:8080->80/tcp`. `docker inspect` prints the container's detailed runtime configuration, including its published ports.

## 3. Pass and inspect an environment variable

Pull Alpine, then start a small container that prints the environment variable and stays running long enough to inspect:

```bash
docker pull alpine:latest
docker run --detach --name docker-guide-env --env DEMO_MESSAGE="hello from the container" alpine:3.20 sh -c 'echo "$DEMO_MESSAGE"; sleep 300'
```

Read the container's output and confirm the configured variable:

```bash
docker logs docker-guide-env
docker inspect --format='{{range .Config.Env}}{{println .}}{{end}}' docker-guide-env
```

The logs should contain `hello from the container`; the inspect output should contain `DEMO_MESSAGE=hello from the container`. The `--env` option sets a variable in the container process environment.

## 4. Compare images and containers

```bash
docker image ls
docker ps
docker ps --all
```

An **image** is the packaged template Docker uses to create containers. A **container** is a running or stopped instance of an image, with its own process state and writable layer. `docker ps` shows running containers; `docker ps --all` also shows stopped ones.

## 5. Prove data survives container removal

Create a named volume and write a file into it using a temporary container:

```bash
docker volume create docker-guide-data
docker run --rm --mount source=docker-guide-data,target=/data alpine:3.20 sh -c 'echo persisted-data > /data/check.txt'
```

The writer exits and is automatically removed by `--rm`. Start a different container with the same volume and read the file:

```bash
docker run --rm --mount source=docker-guide-data,target=/data alpine:3.20 cat /data/check.txt
```

Expected output:

```text
persisted-data
```

The file is still present because it lives in the named volume, not in the removed container's writable layer. The `--mount` option attaches that same volume at `/data` in each container.

## 6. Clean up

Remove the two demonstration containers and then the volume:

```bash
docker rm --force docker-guide-nginx docker-guide-env
docker volume rm docker-guide-data
```

The temporary Alpine containers and the `hello-world` container were already removed by `--rm`. Pulled images remain in the local image cache.

## Screenshots and reproducibility

The Nginx screenshot is in [docker_guide_task1/screenshots](docker_guide_task1/screenshots/). To reproduce the exercise from a clean setup, run the commands above in order; Docker pulls each image the first time it is needed. The named-volume test is complete only when the second Alpine container prints `persisted-data` after the writer container has exited and been removed.
