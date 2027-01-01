# Assignment 02: Deploy a Multi-Tier Web Stack with Terraform and Nginx

## Project Overview
This assignment demonstrates the deployment of a multi-tier web infrastructure on Amazon Web Services (AWS) using Terraform and Nginx.

The infrastructure consists of an Nginx reverse proxy and load balancer connected to three Apache backend servers.

## Technologies Used
- Amazon Web Services (AWS)
- Terraform
- Nginx
- Apache HTTP Server
- Linux
- Bash Scripting
- Git and GitHub

## Architecture
The project includes:

- **VPC:** Provides an isolated virtual network.
- **Public Subnet:** Hosts the web infrastructure.
- **Nginx Server:** Works as a reverse proxy and load balancer.
- **Apache Backend Servers:** Three servers handle incoming web requests.
- **Load Balancing:** Distributes requests between backend servers.
- **HTTPS:** Secures communication through TLS.
- **Caching:** Improves response efficiency.
- **Health Monitoring:** Checks backend server availability.
- **Custom Error Pages:** Handles HTTP 404, 502, and 503 errors.

## Terraform Implementation
Terraform was used to provision and manage AWS resources through Infrastructure as Code (IaC).

The project is organized into reusable modules:

- `networking` – VPC and networking resources.
- `security` – Security groups and access rules.
- `webserver` – EC2 web server resources.

## Project Structure
```text
Assignment02/
├── README.md
├── Assignment02_Solution.pdf
├── project/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── locals.tf
│   ├── terraform.tfvars.example
│   ├── modules/
│   └── scripts/
└── screenshots/
```

## Testing and Verification
The implementation was tested through:

- Terraform configuration validation.
- Infrastructure deployment verification.
- Nginx and Apache connectivity tests.
- Load balancing verification.
- Backend failover testing.
- HTTPS verification.
- Custom error page testing.
- Rate limiting and health monitoring.
- Terraform resource destruction and cleanup.

## Cleanup
After completing the assignment, Terraform destroy was executed to remove the provisioned AWS infrastructure and avoid unnecessary resource charges.

## Submission Contents
This directory contains:

- Assignment solution report in PDF format.
- Terraform project files.
- Reusable Terraform modules.
- Setup scripts.
- Screenshots documenting implementation and testing.

**Course:** Cloud Computing  
**Assignment:** Assignment 02
