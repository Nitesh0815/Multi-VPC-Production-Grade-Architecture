# Multi-VPC Production-Grade Architecture (AWS + Terraform)

A **production-grade AWS infrastructure** built using **Terraform modules**, designed to demonstrate real-world cloud networking, security, scalability, and high availability patterns. This project closely mirrors how infrastructure is designed and managed in real companies, making it an excellent **resume and interview project**.

---

## 📌 Project Highlights

- Fully **modular Terraform architecture**
- Public & Private subnet separation
- Secure access via **Bastion Host**
- Highly available **Application Load Balancer + Auto Scaling Group**
- **Multi-AZ RDS MySQL** database
- Outbound internet access via **NAT Gateway**
- Designed following **AWS Well-Architected Framework** principles

---

## 🏗️ Architecture Overview

**Traffic Flow**:

1. Users access the application via **Route 53** (DNS)
2. Traffic reaches the **Application Load Balancer** in public subnets
3. ALB forwards requests to **EC2 instances** in private subnets (Auto Scaling Group)
4. Application instances access:
   - **RDS MySQL** in private subnets
   - Internet via **NAT Gateway** (for updates, package installs)
5. **Bastion Host** in a public subnet provides secure SSH access to private EC2 instances

> 📷 Architecture diagrams are available in the `diagrams/` directory.

---

## 📁 Repository Structure

```text
.
├── modules/
│   ├── vpc/
│   ├── security/           
│   ├── compute/
│   └── database/
│
├── root/
│   ├── main.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│   ├── backend.tf
│   └── outputs.tf
│
├── scripts/
│   ├── app_setup.sh
│   └── bastion_setup.sh
├── diagrams/
└── README.md
```

---

## 🧱 Module Breakdown

### 1️⃣ VPC Module
**Location:** `modules/vpc`

Creates the core networking layer:

- Custom VPC with DNS support
- Public subnets (ALB, Bastion)
- Private subnets (App, RDS)
- Internet Gateway for inbound traffic
- NAT Gateway for private subnet outbound access
- Separate route tables for public and private subnets

**Key Best Practices**:
- Private resources are never directly exposed to the internet
- NAT Gateway placed in a public subnet

---

### 2️⃣ Security Module
**Location:** `modules/security`

Implements a layered security model using Security Groups:

- **ALB SG**: Allows HTTP (80) from the internet
- **Bastion SG**: Allows SSH (22) from trusted IPs
- **App SG**:
  - HTTP only from ALB
  - SSH only from Bastion
- **DB SG**:
  - MySQL (3306) only from App instances

**Result**: Strict traffic control following the principle of least privilege.

---

### 3️⃣ Compute Module
**Location:** `modules/compute`

Handles application compute and scaling:

- Application Load Balancer
- Target Group with health checks
- Auto Scaling Group (min 2, max 4)
- Launch Template with user-data
- Bastion Host in public subnet

**Key Features**:
- High availability across multiple AZs
- Automatic instance replacement
- Zero direct SSH access to private EC2s

---

### 4️⃣ Database Module
**Location:** `modules/database`

Creates a production-ready RDS setup:

- RDS MySQL 8.0
- Multi-AZ enabled (high availability)
- Private subnet placement
- Dedicated DB subnet group
- No public access

---

## ⚙️ Configuration Guide (Important)

If someone wants to reuse this project, they **must update the following values** in `terraform.tfvars`:

### 🔑 Required Changes

```hcl
project_name   = "my-project"
aws_region     = "us-east-1"

# Networking
vpc_cidr        = "10.0.0.0/16"
public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]
availability_zones = ["us-east-1a", "us-east-1b"]

# EC2
ami_id      = "ami-xxxxxxxx"
instance_type = "t3.micro"
key_name    = "my-keypair"

# Database (DO NOT COMMIT REAL PASSWORDS)
db_name     = "appdb"
db_user     = "admin"
db_password = "change_me"
```

> ⚠️ **Security Tip**: Use AWS Secrets Manager or environment variables instead of plaintext passwords for real production.

---

## 🚀 Deployment Steps

```bash
cd root/
terraform init
terraform validate
terraform plan
terraform apply
```

After apply completes:
- Access the application using the **ALB DNS name** from outputs
- SSH access is done **only via Bastion Host**

---

## 🔐 SSH Access Pattern (Best Practice)

```bash
ssh -i key.pem ec2-user@<BASTION_PUBLIC_IP>
ssh ec2-user@<PRIVATE_INSTANCE_IP>
```

This mirrors real enterprise environments.

---

## 📈 Possible Enhancements

- Replace Bastion Host with **AWS SSM Session Manager**
- Add HTTPS using **ACM + HTTPS Listener**
- Enable RDS backups and snapshots
- Add CloudWatch alarms and dashboards
- CI/CD pipeline for Terraform

---

## 🧠 Author Notes

This project was built to deeply understand **AWS networking, security, and Terraform module design** rather than just provisioning resources. It reflects real-world architecture used in production environments.

---