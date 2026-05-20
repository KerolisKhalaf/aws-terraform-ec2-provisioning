# AWS Infrastructure Provisioning with Terraform

Terraform-based AWS infrastructure provisioning project that automates the deployment of a secure EC2 environment using Infrastructure as Code (IaC) principles.

---

## Technologies Used

- Terraform
- AWS EC2
- AWS IAM
- AWS Security Groups

---

## Architecture Overview

```text
User Request
     ↓
Internet Gateway
     ↓
Security Group (SSH/HTTP)
     ↓
EC2 Instance (Ubuntu)
     ↓
IAM Role (S3 ReadOnly Access)
```

---

## Infrastructure Components

### EC2 Instance
- Ubuntu-based EC2 instance
- Configurable instance type using Terraform variables

### Security Group
- SSH access on port 22
- HTTP access on port 80

### IAM Configuration
- IAM Role attached to EC2
- AmazonS3ReadOnlyAccess policy

### Terraform Features
- Reusable input variables
- Infrastructure outputs
- Automated provisioning workflow

---

## Input Variables

| Variable | Description |
|---|---|
| aws_region | AWS deployment region |
| instance_type | EC2 instance type |

---

## Outputs

| Output | Description |
|---|---|
| public_ip | Public IP of deployed EC2 instance |

---

## Deployment Steps

### Prerequisites

- Install Terraform
- Configure AWS CLI credentials

```bash
aws configure
```

### Initialize Terraform

```bash
terraform init
terraform validate
```

### Review Execution Plan

```bash
terraform plan
```

### Deploy Infrastructure

```bash
terraform apply -auto-approve
```

### Destroy Infrastructure

```bash
terraform destroy -auto-approve
```

---

## Future Improvements

- Load Balancer integration
- Multi-instance deployment
- CloudWatch monitoring
- Remote Terraform state management

---
<!-- 
## Deployment Preview

_Add screenshots here after deployment (AWS Console or Terraform apply output)._ -->