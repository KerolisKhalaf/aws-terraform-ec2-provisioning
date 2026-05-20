# AWS Infrastructure Provisioning with Terraform

This repository contains Terraform configuration files to automate the deployment of a basic, secure, and scalable infrastructure on AWS. 

## 🏗️ Architecture Diagrams
Here is a high-level look at what we are building:
[User Request] ---> [Internet Gateway] ---> [Security Group (Ports: 22, 80)] ---> [EC2 Instance (Ubuntu)]
|
[IAM ReadOnly Role]
## 🚀 Resources Created
- **EC2 Instance:** Ubuntu Server driven by configurable variables.
- **Security Group:** Configured with inbound rules for SSH (22) and HTTP (80).
- **IAM Basics:** EC2 Instance Profile with AmazonS3ReadOnlyAccess policy attached.
- **Input Variables:** Region, and Instance type configuration.
- **Outputs:** Public IP address of the deployed EC2 instance.

## 🛠️ Step-by-Step Commands

Follow these steps to initialize and deploy the infrastructure:

### Prerequisites
1. Install [Terraform](https://developer.hashicorp.com/terraform/downloads).
2. Configure your AWS credentials locally using `aws configure`.

### Deployment Steps

1. **Initialize Terraform** (Downloads providers and modules):
   ```bash
   terraform init
   terraform validate

   **Generate Execution Plan** (Review what will be created):
   ```bash
   terraform plan
   terraform apply -auto-approve



   **Destroy Infrastructure** (Clean up resources to avoid costs):
   ```bash
   terraform destroy -auto-approve