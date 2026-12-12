# Install Docker Engine on Ubuntu

Use these steps on your own Ubuntu Linux machine or VM. They install Docker Engine from Docker's official APT repository. Do not run them on a Glynac server or another shared/production host.

If you use Docker Desktop or already have Docker Engine installed, start Docker and continue with the [main walkthrough](../README.md).

## Install

Update APT and install the tools needed to add Docker's repository:

```bash
sudo apt-get update
sudo apt-get install ca-certificates curl
```

Create APT's keyring directory, download Docker's signing key, and allow APT to read it:

```bash
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

Add Docker's repository for the Ubuntu release running on this machine:

```bash
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

Refresh the package index and install Docker Engine, its CLI, container runtime, and the Buildx and Compose plugins:

```bash
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Start Docker now and configure it to start automatically on future boots:

```bash
sudo systemctl enable --now docker
```

## Verify the installation

Check the client and server versions:

```bash
sudo docker version
```

Run Docker's verification container:

```bash
sudo docker run --rm hello-world
```

The command downloads the `hello-world` image if necessary, runs its short-lived container, and should print `Hello from Docker!`. Docker removes the container after it exits because of `--rm`; the image stays downloaded.

Continue with the [main Docker walkthrough](../README.md) to inspect images and containers, publish the Nginx port, pass an environment variable, and test named-volume persistence.
