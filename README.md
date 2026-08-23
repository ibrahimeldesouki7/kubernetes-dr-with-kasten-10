# 🛡️ Kasten K10 — Kubernetes Backup & Disaster Recovery

A hands-on collection of projects demonstrating **Kasten K10** deployment and configuration for Kubernetes backup, restore, and disaster recovery. Covers both local Minikube and production-grade AWS EKS environments, with Terraform-provisioned AWS backing storage.

---

## 📁 Repository Structure

```
18.kasten_10/
├── 01.Kasten-Minikube/              # K10 on local Minikube cluster
│   ├── prerequisites.sh             # Install Docker, kubectl, Minikube, K9s, Helm
│   ├── deploy.sh                    # Install & port-forward K10 via Helm
│   ├── delete.sh                    # Uninstall K10 and clean up
│   ├── k10-values.yaml              # Helm values override for K10
│   └── simple-project/              # Sample containerized app (Docker + K8s + Ansible)
│
├── 02.Kasten-EKS/                   # K10 on AWS EKS (production)
│   ├── prerequisites.sh             # Install tooling prerequisites
│   ├── aws-eks-app-deploy.yaml      # Ansible playbook: create EKS cluster + deploy app
│   ├── aws-eks-app-remove.yaml      # Ansible playbook: tear down EKS cluster
│   ├── simple-project/              # Sample app manifests (Deployment + Service)
│   └── Terraform/                   # Terraform modules to provision EKS + IAM + S3
│       ├── kasten-deployment.sh     # Full K10 EKS install script (Helm + eksctl + OIDC)
│       ├── delete-kasten-deployment.sh  # Teardown script
│       └── modules/
│           ├── s3_bucket/           # S3 bucket for K10 backup storage
│           └── users/               # IAM user + access key for K10
│
└── Terraform_S3-Bucket_IAM-User/    # Standalone Terraform: S3 + IAM user for K10
    ├── main.tf                      # S3 bucket, IAM user, access key, S3 policy
    ├── variables.tf                 # Input variables
    └── output.tf                    # Output: access key, secret key, user ARN
```

---

## 📦 Projects Overview

### `01.Kasten-Minikube`
> Deploy **Kasten K10** on a local **Minikube** cluster for development and testing.
- Automated tooling setup: Docker, kubectl, Minikube, K9s, Helm
- K10 installed via official Helm chart (`kasten/k10`)
- Access via `kubectl port-forward` on `localhost:8080`
- Includes a sample web app (Dockerized + Kubernetes-deployed) as a backup target

### `02.Kasten-EKS`
> Deploy **Kasten K10** on **AWS EKS** for production-grade backup & DR.
- EKS cluster provisioned with `eksctl`
- IAM OIDC provider associated with the cluster for native AWS integration
- K10 installed via Helm with AWS credentials and external LoadBalancer gateway
- Terraform modules provision the required **S3 bucket** and **IAM user** for backup storage
- Ansible playbooks automate the full cluster lifecycle (create, deploy app, destroy)
- K10 UI exposed via AWS LoadBalancer with **token-based authentication**

### `Terraform_S3-Bucket_IAM-User`
> Standalone Terraform configuration to provision the **AWS backing infrastructure** for K10 backups.
- Creates an S3 bucket for Kasten backup storage
- Creates a dedicated `k10-user` IAM user with programmatic access keys
- Attaches an IAM policy granting full S3 permissions to the K10 user

---

## 🛠️ Technologies & Tools

| Tool / Technology | Purpose |
|---|---|
| **Kasten K10** | Kubernetes-native backup, restore & disaster recovery |
| **Helm** | K10 deployment via `kasten/k10` Helm chart |
| **Minikube** | Local Kubernetes cluster for dev/test |
| **AWS EKS** | Managed Kubernetes cluster for production |
| **eksctl** | EKS cluster provisioning & IAM OIDC setup |
| **kubectl** | Kubernetes CLI for resource management |
| **K9s** | Terminal-based Kubernetes dashboard |
| **Terraform** | Infrastructure as Code (S3 bucket, IAM user/policy) |
| **AWS S3** | Object storage backend for K10 backups |
| **AWS IAM** | Identity & access management for K10 service account |
| **Ansible** | EKS cluster lifecycle automation (create/destroy) |
| **Docker** | Containerized sample application |
| **Bash Scripts** | Automated install, deploy, and teardown workflows |

---

## 🚀 Quick Start

### 1. Minikube (Local)

```bash
cd 01.Kasten-Minikube

# Install prerequisites (Docker, kubectl, Minikube, K9s, Helm)
bash prerequisites.sh

# Start Minikube
minikube start --driver=docker

# Deploy Kasten K10
bash deploy.sh

# Open in browser
open http://127.0.0.1:8080/k10/
```

### 2. AWS EKS (Production)

```bash
cd 02.Kasten-EKS/Terraform

# Provision S3 + IAM backing infrastructure
terraform init && terraform apply

# Deploy K10 on EKS
bash kasten-deployment.sh

# Access URL printed at the end — append /k10/# to the LoadBalancer URL
# Token is saved to token.txt
```

---

## 🔑 Authentication

- **Minikube**: No auth required by default (port-forward only)
- **EKS**: Token-based authentication enabled. Token is exported to `token.txt` after deployment

---

## 🧹 Teardown

```bash
# Minikube
bash 01.Kasten-Minikube/delete.sh

# EKS
bash 02.Kasten-EKS/Terraform/delete-kasten-deployment.sh
ansible-playbook 02.Kasten-EKS/aws-eks-app-remove.yaml
```
