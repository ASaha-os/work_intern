## We are going to install Docker on a Linux system. Please ensure you have sudo privileges before proceeding.

Install from Docker's official repository:
```https://docs.docker.com/engine/install/```

Install Linux packages for Docker from the official Docker repository. Follow the instructions for your specific Linux distribution (e.g., Ubuntu, Debian, CentOS, Fedora).

Update your package index and install the required packages:

```bash 
sudo apt-get update
sudo apt-get install docker-engine

```
Now you can verify that Docker is installed correctly by running the following command:

```bash
docker --version
```
Now that Docker is installed, you can start the Docker service and enable it to start on boot:

```bash
sudo systemctl start docker
sudo systemctl enable docker
```

Lets run a test Docker container to ensure everything is working correctly:

```bash
sudo docker run -d --name test-container -p 8080:80 nginx:alpine
```

Check if the container is running:

```bash
sudo docker ps
```
The output should show the test-container running. You can access the Nginx server by navigating to http://localhost:8080 in your web browser.
Screenshot is added in : */screenshots/nginx_server.png*

Now that Docker is installed and running, you can start using it to create and manage containers for your applications.

Lets clean up by stopping and removing the test container:

```bash
sudo docker stop test-container
sudo docker rm test-container
```

This concludes the Docker installation and basic usage guide. You can now explore more advanced Docker features and commands to manage your containers and images effectively.


