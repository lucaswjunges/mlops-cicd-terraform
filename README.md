# DevOps CI/CD Project

A complete DevOps demonstration project implementing CI/CD pipeline with GitHub Actions, Docker containerization, and Infrastructure as Code using Terraform.

## Project Overview

This project demonstrates the practical implementation of DevOps principles and tools as part of a research project on DevOps & CI/CD Fundamentals. It includes:

- ✅ Containerized Flask web application
- ✅ Automated testing with pytest
- ✅ CI/CD pipeline using GitHub Actions
- ✅ Docker containerization for consistent deployments
- ✅ Infrastructure as Code with Terraform (AWS)
- ✅ GitHub Container Registry integration

## Quick Start

### Prerequisites

- Python 3.9+
- Docker
- Git
- GitHub account

### Local Setup

1. Clone the repository:
```bash
git clone <your-repo-url>
cd devops-project
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Run the application:
```bash
python app.py
```

4. Run tests:
```bash
pytest test_app.py -v
```

### Docker

Build and run the container:
```bash
docker build -t devops-project:latest .
docker run -d -p 5000:5000 devops-project:latest
```

Access the application at `http://localhost:5000`

## CI/CD Pipeline

The GitHub Actions workflow automatically:

1. **Tests** - Runs pytest on every push and PR
2. **Builds** - Creates Docker image on main branch pushes
3. **Pushes** - Uploads image to GitHub Container Registry
4. **Deploys** - Simulates deployment (can be extended for real deployments)

## Infrastructure as Code

The `main.tf` file contains Terraform configuration for:

- AWS EC2 instance with Docker
- Security group for web traffic
- Automated container deployment

To use:
```bash
terraform init
terraform plan -var="github_username=<your-username>"
terraform apply -var="github_username=<your-username>"
```

## Project Structure

```
.
├── app.py                  # Flask application
├── test_app.py            # Unit tests
├── requirements.txt       # Python dependencies
├── Dockerfile            # Container definition
├── main.tf              # Terraform infrastructure
├── .github/
│   └── workflows/
│       └── main.yml     # CI/CD pipeline
├── .gitignore          # Git ignore rules
├── README.md           # Project documentation
└── CLAUDE.md          # Claude Code guidance
```

## Technologies Used

- **Python/Flask** - Web application framework
- **Docker** - Containerization
- **GitHub Actions** - CI/CD automation
- **Terraform** - Infrastructure as Code
- **pytest** - Testing framework
- **GitHub Container Registry** - Container storage

## Next Steps

To deploy this project:

1. Create a GitHub repository
2. Push this code to the repository
3. GitHub Actions will automatically trigger
4. Monitor the Actions tab for pipeline execution
5. Configure AWS credentials for Terraform deployment (optional)

## Author

Lucas William Junges
DevOps Research Project - August 2025