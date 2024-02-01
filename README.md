# ☁️ Cloud Infrastructure Automation (2024)

> **Career Context:** Built in 2024 as a Senior Cloud Engineer. This project demonstrates absolute mastery over modern DevOps practices, treating infrastructure as software. It showcases the critical transition into highly scalable, cloud-native environments, emphasizing Infrastructure-as-Code (IaC), security-first network design, and automated CI/CD pipelines.

## 📖 Executive Summary
This repository contains a robust, production-grade Infrastructure-as-Code (IaC) configuration utilizing Terraform to provision a highly available, auto-scaling architecture on Amazon Web Services (AWS). It defines the entire cloud footprint—encompassing isolated networking tiers, auto-scaling compute clusters, and resilient database layers—in declarative code, allowing the infrastructure to be version-controlled, peer-reviewed, and deployed consistently across multiple environments.

## 🏗️ System Architecture

```mermaid
graph TD
    User[Internet Traffic] --> IGW[Internet Gateway]
    IGW --> ALB[Application Load Balancer - Public Subnet]
    
    subgraph Virtual Private Cloud (VPC)
        ALB --> ECS[ECS Fargate Tasks - Private Subnet]
        ECS --> RDS[(Multi-AZ RDS PostgreSQL - Private Subnet)]
    end
    
    TF[Terraform CLI / CI Pipeline] -->|State Lock| DynamoDB[(DynamoDB Lock Table)]
    TF -->|State Storage| S3[(S3 Backend)]
    TF -->|Provisions via API| IGW
```

## ✨ Core Features & Functionality
* **Remote State Management:** Safely stores the `.tfstate` in an encrypted S3 bucket, while utilizing DynamoDB for state locking. This ensures that multiple engineers or CI/CD pipelines do not corrupt the infrastructure state by running concurrent apply commands.
* **Security-First Network Isolation:** Implements strict VPC subnetting. The Application Load Balancer (ALB) resides in the Public Subnets to receive internet traffic. However, the application compute (ECS) and the database (RDS) are locked deep within Private Subnets without public IP addresses, reachable only via the ALB and NAT Gateways.
* **Target Tracking Auto Scaling:** The ECS Fargate cluster is hooked into CloudWatch metrics. It dynamically spins up new container tasks during traffic spikes (based on CPU utilization exceeding 70%) and gracefully scales them down during off-peak hours to save costs.
* **Modular Infrastructure:** The code is meticulously separated into reusable Terraform modules (`vpc`, `ecs`, `rds`, `alb`). This DRY (Don't Repeat Yourself) approach allows the exact same modules to spin up a tiny `dev` environment and a massive `prod` environment simply by altering input variables.

## 🧠 Design Decisions & Trade-offs
### Terraform vs. AWS CloudFormation
While CloudFormation is native to AWS, Terraform was chosen for its cloud-agnostic HCL (HashiCorp Configuration Language), massive open-source ecosystem, and superior module capabilities. Terraform's plan output provides significantly better visibility into exactly what will be created, modified, or destroyed before the apply execution occurs.

### ECS Fargate vs. Kubernetes (EKS)
For many organizations, deploying a full Kubernetes cluster introduces severe operational overhead and requires a dedicated platform engineering team to manage control planes. AWS ECS with Fargate Serverless Compute was chosen to provide the benefits of container orchestration (rolling deployments, auto-scaling) without the massive operational burden of managing underlying EC2 worker nodes.

## 📂 Project Structure
```text
cloud-infrastructure-automation/
├── environments/
│   ├── dev/
│   └── prod/
│       ├── main.tf           # Module orchestrator for the production environment
│       ├── variables.tf      # Environment-specific input variables
│       ├── outputs.tf        # Resources exported after deployment
│       ├── backend.tf        # S3 and DynamoDB remote state configuration
│       └── providers.tf      # AWS provider and version constraints
└── modules/                  # Reusable Infrastructure Components
    ├── vpc/                  # Networking, Subnets, Gateways, Route Tables
    ├── alb/                  # Load Balancing, Target Groups, Listeners
    ├── ecs/                  # Fargate Clusters, Task Definitions, Auto Scaling
    └── rds/                  # PostgreSQL Instances, DB Subnet Groups
```

## 🚀 Setup & Installation

### Prerequisites
- **Terraform** (v1.5.0 or higher)
- **AWS CLI** configured with appropriate Administrator credentials

### Deployment
1. **Navigate to the desired environment:**
   ```bash
   cd environments/prod
   ```
2. **Initialize Terraform:**
   This downloads the AWS provider plugins and initializes the S3 remote state backend.
   ```bash
   terraform init
   ```
3. **Review the Execution Plan:**
   This strictly outputs what Terraform intends to change without actually touching AWS.
   ```bash
   terraform plan
   ```
4. **Apply the Infrastructure:**
   ```bash
   terraform apply
   ```

## ⚙️ CI/CD Deployment Pipeline
The project utilizes a GitHub Actions CI/CD pipeline (`.github/workflows/ci.yml`). On a Pull Request, the pipeline runs `terraform fmt` to enforce styling, `terraform validate` to catch syntax errors, and `terraform plan` to output the exact infrastructure diff. This allows senior engineers to review the exact AWS changes as part of the PR code review process before it gets merged and applied.

