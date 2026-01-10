# 🚀 EKS + Jenkins + Terraform CI/CD Project

## 📌 Project Overview

This project demonstrates an **end-to-end DevOps implementation** where application infrastructure is provisioned using **Terraform**, and application delivery is automated using a **Jenkins-based CI/CD pipeline** to deploy a containerized application on **Amazon EKS (Kubernetes)**.

The solution follows **cloud-native and security best practices**, including:
- Non-root containers
- Immutable Docker images
- Dynamic configuration injection
- Automated container security scanning

---

## 🏗️ Architecture Overview

Developer
|
| (git push)
v
GitHub Repository
|
| (Webhook trigger)
v
Jenkins Pipeline (EC2)
|
|-- Build Docker Image
|-- Trivy Security Scan
|-- Push Image to Amazon ECR
|-- Deploy to Amazon EKS
|
Amazon EKS (Kubernetes)
|
|-- Deployment (2 replicas)
|-- Service (LoadBalancer)
|
AWS Load Balancer
|
v
Application Accessible via DNS


---

## 🧰 Tools & Technologies Used

| Category               | Tools                   |
|------------------------|-------------------------|
| Cloud Provider         | AWS                     |
| Infrastructure as Code | Terraform               |
| Containerization       | Docker                  |
| Container Registry     | Amazon ECR              |
| CI/CD                  | Jenkins                 |
| Container Security     | Trivy                   |
| Orchestration          | Kubernetes (Amazon EKS) |
| Web Server             | NGINX (non-root image)  |

---

## 🏗️ Infrastructure Provisioning (Terraform)

Terraform is used to provision the complete Kubernetes-ready infrastructure, including:

- Custom VPC with public and private subnets
- NAT Gateway for outbound internet access from private subnets
- Amazon EKS Cluster
- Managed Node Group

### Key Highlights

- Uses official Terraform AWS modules
- Worker nodes run in private subnets
- Scalable managed node groups
- Infrastructure fully managed using Infrastructure as Code (IaC)

---

## 🔄 CI/CD Pipeline Workflow (Jenkins)

The Jenkins pipeline is fully defined using **Pipeline-as-Code** (`Jenkinsfile`) and performs the following steps:

1. Checkout source code from GitHub
2. Resolve AWS Account ID dynamically (no hardcoding)
3. Build Docker image
4. Perform security scanning using **Trivy**
   - Pipeline fails on HIGH or CRITICAL vulnerabilities
5. Push Docker image to **Amazon ECR**
6. Deploy application to **Amazon EKS**
   - Image reference is injected dynamically into Kubernetes manifests

Each pipeline run produces an **immutable Docker image** tagged using the Jenkins build number.

---

## ☸️ Kubernetes Deployment Details

### Deployment
- 2 replicas for high availability
- Non-root container execution for security
- Rolling updates enabled by default

### Service
- Type: `LoadBalancer`
- Exposes application externally using AWS ELB
- Traffic flow:

Internet → ELB → Kubernetes Service → Pod (8080)


---

## 🌍 Application Access

After a successful pipeline execution, the application is accessible via:


http://<AWS-LoadBalancer-DNS-Name>

The application serves content from `index.html`.

Any change to `index.html` automatically triggers a **new deployment** through the CI/CD pipeline.

---

## 🔁 Continuous Deployment in Action

Any change to the following files will trigger the pipeline:

- `index.html`
- `Dockerfile`
- Kubernetes manifests

Resulting in:

- New Git commit
- Jenkins pipeline execution
- New Docker image build
- Rolling update on Amazon EKS

---

## 🔐 Security Best Practices

- Non-root Docker containers
- No hardcoded AWS account IDs
- Dynamic image injection during deployment
- Automated vulnerability scanning using Trivy
- Immutable container images
- Infrastructure managed via Terraform

---

## 👤 Author

**Cheedella Jinesh**
DevOps / Cloud Engineer

