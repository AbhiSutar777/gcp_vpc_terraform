# GCP VPC Infrastructure using Terraform

## Project Overview

This project demonstrates the provisioning of Google Cloud Platform (GCP) networking and compute infrastructure using **Terraform (Infrastructure as Code)**.

The objective is to design and deploy a custom VPC network with public and private subnets, compute instances, firewall rules, Cloud Router, Cloud NAT, and secure connectivity.

The project focuses on understanding GCP networking concepts and implementing infrastructure automation using Terraform.

## Architecture

![alt text](Gemini_Generated_Image_06bfbd083823db34.png)

The infrastructure consists of:

- Custom VPC Network
- Web Subnet
- Application Subnet
- Firewall Rules
- Web Compute Engine VM
- Private Application Compute Engine VMs
- Cloud Router
- Cloud NAT
- Identity-Aware Proxy (IAP) for secure SSH access
- Private Google Access
- VPC Flow Logs

## GCP Services Used

| GCP Service | Purpose |
|---|---|
| VPC Network | Custom network infrastructure |
| Subnets | Network segmentation |
| Compute Engine | Virtual machine provisioning |
| Firewall Rules | Control network traffic |
| Cloud Router | Dynamic routing support |
| Cloud NAT | Outbound internet access for private VMs |
| IAP | Secure SSH access to private VMs |
| Private Google Access | Access Google APIs without external IPs |
| VPC Flow Logs | Network traffic monitoring |
| Cloud Storage | Optional future storage integrations |

## Terraform Concepts Implemented

- GCP Terraform Provider Configuration
- Resource Provisioning
- Input Variables
- Output Values
- Terraform Modules
- Infrastructure Dependencies
- Terraform Plan and Apply
- Terraform Destroy
- Infrastructure Validation

## Network Architecture

The project uses a custom VPC with separate web and application subnets.

### Web Tier
- Web Compute Engine instance.
- Connected to the web subnet.
- Firewall rules control permitted traffic.

### Application Tier
- Two application Compute Engine instances.
- Deployed in the application subnet.
- No external IP addresses.
- Outbound internet connectivity through Cloud NAT.
- Secure SSH connectivity using IAP.

### Network Connectivity
- Cloud Router and Cloud NAT provide outbound internet connectivity to private application VMs.
- Private Google Access enables access to supported Google APIs.
- VPC Flow Logs provide network traffic visibility.

## Project Structure

```text
gcp-vpc-terraform/
│
├── modules/
│   ├── networking/
│   └── compute/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars.example
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

*The directory structure may vary depending on the final module implementation.*

## Prerequisites

Before deploying the infrastructure, ensure the following are installed and configured:

- Google Cloud Platform Account
- Google Cloud SDK (gcloud CLI)
- Terraform
- Google Cloud Project
- Appropriate GCP IAM permissions
- Authenticated GCP credentials

## Deployment Instructions

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/gcp-vpc-terraform.git
```

### 2. Navigate to the Project Directory

```bash
cd gcp-vpc-terraform
```

### 3. Authenticate with GCP

```bash
gcloud auth application-default login
```

### 4. Initialize Terraform

```bash
terraform init
```

### 5. Format Terraform Files

```bash
terraform fmt -recursive
```

### 6. Validate Configuration

```bash
terraform validate
```

### 7. Review Execution Plan

```bash
terraform plan
```

### 8. Deploy Infrastructure

```bash
terraform apply
```

Review the execution plan and confirm when prompted.

## Destroy Infrastructure

To avoid unnecessary cloud resource charges during this learning project, destroy the infrastructure after completing your experiments.

```bash
terraform destroy
```

Review the resources before confirming destruction.

**Note:** Terraform state is maintained locally for this learning project. Remote state configuration is intentionally excluded.

## Learning Outcomes

Through this project, I gained practical experience with:

- Designing custom VPC networks in GCP.
- Understanding public and private subnet configurations.
- Provisioning Compute Engine instances using Terraform.
- Implementing firewall rules and network segmentation.
- Configuring Cloud Router and Cloud NAT.
- Understanding secure access to private VMs using IAP.
- Implementing Private Google Access.
- Monitoring network traffic through VPC Flow Logs.
- Writing reusable Terraform configurations using modules.
- Managing infrastructure lifecycle using Terraform.

## Future Enhancements

- Implement separate Development and Production environments.
- Integrate Terraform with GitHub Actions for CI/CD.
- Implement additional IAM and service account configurations.
- Explore GCP monitoring and logging services.
- Extend the infrastructure to support data engineering workloads.

## Disclaimer

This project is developed for learning and educational purposes.

Cloud resources are provisioned for experimentation and destroyed after use to minimize unnecessary GCP costs.

---

**Author:** Abhijeet Sutar

**Technologies:** Google Cloud Platform | Terraform | Infrastructure as Code | Networking | Compute Engine