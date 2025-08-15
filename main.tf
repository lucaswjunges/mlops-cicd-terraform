# Configure the cloud provider (e.g., AWS)
provider "aws" {
  region = "us-east-1"
}

# Define a variable for the GitHub username
variable "github_username" {
  type        = string
  description = "The GitHub username/organization that owns the container registry."
}

# Define a security group to allow inbound web traffic
resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow HTTP inbound traffic"
  
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Allow traffic from any IP
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Define a resource for a virtual machine
resource "aws_instance" "app_server" {
  ami                    = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2 AMI
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.web_sg.id]  # Attach the security group
  
  # The user_data script runs on instance startup.
  # It updates the OS, installs Docker, pulls the latest image from our registry,
  # and runs the container, mapping port 80 on the host to port 5000 in the container.
  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y docker
    service docker start
    usermod -a -G docker ec2-user
    
    # Log in to GHCR (requires instance profile with secrets access, or pre-configured credentials)
    # For this conceptual example, we assume the image is public.
    docker pull ghcr.io/${var.github_username}/devops-project:latest
    docker run -d -p 80:5000 ghcr.io/${var.github_username}/devops-project:latest
  EOF
  
  tags = {
    Name = "DevOps-Project-Server"
  }
}

# Output the public IP address of the instance
output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.app_server.public_ip
}