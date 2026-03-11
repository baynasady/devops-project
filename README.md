# DevOps Project — Network & Cloud Practical Work

**Student:** [Votre Nom]  
**Course:** Practical Work: Network and Cloud  
**Instructor:** Sivasothy SHANMUGALINGAM

---

## Project Description

This project demonstrates a basic **DevOps pipeline** using Docker to containerize and deploy a simple Python Flask web application. It covers:

- Writing a `Dockerfile` to build a container image
- Using `docker-compose` for easy local deployment
- A `deploy.sh` shell script for automated build & run
- A REST API with a health check endpoint

---

## Project Structure

```
devops-project/
├── src/
│   └── main.py          # Flask web application
├── Dockerfile           # Container image definition
├── docker-compose.yml   # Multi-container orchestration config
├── requirements.txt     # Python dependencies
├── deploy.sh            # Automated deployment script
└── README.md            # This file
```

---

## Prerequisites

- Linux / Ubuntu
- [Docker Engine](https://docs.docker.com/engine/install/ubuntu/)

Install Docker on Ubuntu:
```bash
sudo apt update
sudo apt install docker.io -y
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER  # Add yourself to the docker group
```

---

## How to Run

### Option 1 — Using the deploy script (recommended)

```bash
chmod +x deploy.sh
./deploy.sh
```

### Option 2 — Using Docker directly

```bash
# Build the image
docker build -t devops-project:1.0.0 .

# Run the container
docker run -d --name devops-app -p 8080:8080 devops-project:1.0.0
```

### Option 3 — Using Docker Compose

```bash
docker-compose up -d
```

---

## Verify the App is Running

```bash
# Check container status
docker ps

# Test the API
curl http://localhost:8080/
curl http://localhost:8080/health

# View logs
docker logs devops-app
```

**Expected response from `/`:**
```json
{
  "message": "Hello from DevOps Project!",
  "hostname": "container-id",
  "version": "1.0.0"
}
```

**Expected response from `/health`:**
```json
{ "status": "ok" }
```

---

## Docker Concepts Used

| Concept | Description |
|--------|-------------|
| `FROM` | Base image (Python 3.13-slim) |
| `WORKDIR` | Sets working directory in the container |
| `COPY` | Copies files into the image |
| `RUN` | Executes commands during image build |
| `EXPOSE` | Documents which port the app listens on |
| `USER` | Runs the app as a non-root user (security best practice) |
| `CMD` | Default command to start the app |

---

## Key Docker Commands

```bash
docker build -t <image:tag> .         # Build image
docker run -d -p 8080:8080 <image>    # Run container in background
docker ps                              # List running containers
docker logs <container>                # View container logs
docker stop <container>                # Stop a container
docker rm <container>                  # Remove a container
docker images                          # List local images
docker push <user/image:tag>           # Push image to Docker Hub
```

---

## References

- [Docker Documentation](https://docs.docker.com)
- [Flask Documentation](https://flask.palletsprojects.com)
- [Writing a Dockerfile](https://docs.docker.com/guides/docker-concepts/building-images/writing-a-dockerfile/)
