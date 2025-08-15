# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a DevOps demonstration project that implements a complete CI/CD pipeline for a Flask web application. It showcases DevOps best practices including containerization, automated testing, continuous integration, and infrastructure as code.

## Key Components

- **Flask Application**: Simple Python web app (app.py) that returns "Hello, DevOps World!"
- **Docker**: Containerized application for consistent deployment across environments
- **GitHub Actions**: CI/CD pipeline that automates testing, building, and deployment
- **Terraform**: Infrastructure as Code for provisioning AWS resources
- **Testing**: Unit tests using pytest framework

## Common Commands

### Local Development
```bash
# Install dependencies
pip install -r requirements.txt

# Run the Flask application locally
python app.py

# Run tests
pytest test_app.py -v

# Build Docker image
docker build -t devops-project:latest .

# Run Docker container locally
docker run -d -p 5000:5000 devops-project:latest

# Test the running container
curl http://localhost:5000/
```

### Docker Operations
```bash
# Stop and remove test containers
docker stop devops-test && docker rm devops-test

# Push to GitHub Container Registry (requires authentication)
docker tag devops-project:latest ghcr.io/[username]/devops-project:latest
docker push ghcr.io/[username]/devops-project:latest
```

### Terraform Commands (Conceptual)
```bash
# Initialize Terraform
terraform init

# Plan infrastructure changes
terraform plan -var="github_username=[your-username]"

# Apply infrastructure changes
terraform apply -var="github_username=[your-username]"

# Destroy infrastructure
terraform destroy -var="github_username=[your-username]"
```

## CI/CD Pipeline Architecture

The GitHub Actions workflow (.github/workflows/main.yml) implements a three-stage pipeline:

1. **Test Stage**: Runs on every push and pull request
   - Sets up Python environment
   - Installs dependencies
   - Runs pytest suite

2. **Build & Push Stage**: Runs only on main branch pushes
   - Builds Docker image
   - Pushes to GitHub Container Registry (ghcr.io)
   - Requires test stage to pass

3. **Deploy Stage**: Simulates deployment
   - Triggered after successful build
   - In production, would deploy to actual infrastructure

## Project Structure

```
/
├── app.py                          # Flask application
├── requirements.txt                # Python dependencies
├── test_app.py                    # Unit tests
├── Dockerfile                     # Container definition
├── main.tf                        # Terraform infrastructure
├── .github/
│   └── workflows/
│       └── main.yml              # CI/CD pipeline
└── CLAUDE.md                     # This file
```

## Important Notes

- Flask version is pinned to 3.0.0 with Werkzeug 3.0.0 for compatibility
- The application runs on port 5000 inside the container
- GitHub Actions uses the GITHUB_TOKEN secret for registry authentication
- Terraform configuration is conceptual and requires AWS credentials to apply
- The EC2 instance in Terraform uses Amazon Linux 2 AMI

## Testing Strategy

- Unit tests verify the Flask endpoint returns correct status and content
- Docker build is tested locally before pushing
- CI pipeline runs tests before any deployment
- Container health can be verified with curl commands