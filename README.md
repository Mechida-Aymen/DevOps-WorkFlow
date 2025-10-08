# 🚀 CRUD App - DevOps Workflow

This project demonstrates a **complete DevOps workflow** for a .NET + Angular CRUD application deployed on **Azure infrastructure** using **Terraform**, **Ansible**, **Jenkins**, **Docker**, and **Kubernetes**.  

It showcases **Infrastructure as Code (IaC)**, **CI/CD pipelines**, **Blue-Green deployments**, and **bare-metal Kubernetes orchestration** for a robust and automated delivery pipeline.

---

## 🧱 Project Overview

The goal of this project is to build a **real-world DevOps pipeline** for an enterprise-like CRUD application.  

It includes:
- Automated environment provisioning on Azure using **Terraform**
- Configuration management and deployment using **Ansible**
- CI/CD automation with **Jenkins**
- Containerization using **Docker**
- Workload orchestration via **Kubernetes**
- Blue-Green deployment strategy for zero downtime in production

---

## 📦 Project Structure

```bash
📁 infra
├── Jenkinsfile_dev                → CI/CD pipeline for Development
├── Jenkinsfile_prod               → CI/CD pipeline for Production (Blue-Green with Helm)
├── Jenkinsfile_IaC                → Pipeline for Terraform + Ansible execution (IaC)
├── configuration_ansible/         → Ansible playbooks & roles
│   ├── bluegreen-deploy.yml
│   ├── upgrade_app_dev.yaml
│   ├── group_vars/
│   └── roles/
│       ├── prerequisites/
│       ├── container-runtime/
│       ├── kubernetes-common/
│       ├── master/
│       ├── worker/
│       ├── helm/
│       └── metrics-server/
├── terraform/                     → Terraform infrastructure modules
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── modules/
│       ├── ressource_group/
│       ├── network/
│       ├── subnet/
│       ├── NSG/
│       ├── load_balancer/
│       └── compute/
├── k8s/
│   └── 3tier/
│       ├── app-chart/             → Helm chart for 3-tier app (frontend, backend, DB)
│       ├── dev/
│       ├── Dockerfile
│       ├── values-dev.yaml
│       ├── values-prod.yaml
│       └── templates/
│           ├── backend-deployment.yaml
│           ├── frontend-deployment.yaml
│           ├── sqlserver.yaml
│           ├── hpa.yaml
│           ├── limitrange.yaml
│           ├── resourcequota.yaml
│           ├── networkpolicy.yaml
│           └── ingress.yaml
└── inventory_script.sh            → Dynamic inventory script for Ansible
```

---

## ⚙️ Tools & Technologies

| Category | Tools |
|-----------|--------|
| **Cloud Provider** | Azure (Bare-metal Kubernetes Cluster) |
| **Infrastructure as Code** | Terraform |
| **Configuration Management** | Ansible |
| **CI/CD Automation** | Jenkins |
| **Containerization** | Docker |
| **Orchestration** | Kubernetes |
| **Application Stack** | .NET (Backend), Angular (Frontend), SQL Server (Database) |
| **Security & Deployment** | Blue-Green Deployment, Role-Based Access Control (RBAC) |

---

## 🌍 Architecture Overview

### 🧩 DevOps Workflow Schema
```text
Developer Commit (Git)
        ↓
     Jenkins CI/CD
        ↓
 ┌───────────────┐
 │  Terraform     │  →  Provision Azure Infrastructure
 └───────────────┘
        ↓
 ┌───────────────┐
 │   Ansible      │  →  Configure VMs, Install K8s, Deploy App
 └───────────────┘
        ↓
 ┌───────────────┐
 │  Kubernetes    │  →  Run containers, manage scaling (HPA)
 └───────────────┘
```

### 🏗️ Infrastructure Schema
```text
Azure
 ├── Resource Group
 ├── Virtual Network + Subnets
 ├── Load Balancer
 ├── Network Security Groups (NSG)
 ├── VMs (Master + Worker Nodes)
 └── SQL Server Container
```

---

## 🧰 Jenkins Pipelines

### 🔧 `Jenkinsfile_dev`
- Builds and tests the .NET & Angular apps
- Runs SonarQube analysis
- Builds Docker images
- Pushes images to registry
- Deploys to **Development Environment** on Kubernetes

### 🔵 `Jenkinsfile_prod`
- Performs the same steps as Dev
- Uses **Helm Blue-Green Deployment** to ensure zero downtime
- Swaps traffic once validation is successful

### ☁️ `Jenkinsfile_IaC`
- Executes **Terraform** to provision Azure infrastructure
- Executes **Ansible** to configure VMs, install dependencies, and deploy Kubernetes components

---

## 🔐 Kubernetes Configuration

The cluster includes:
- **Deployments & Services** for each app component
- **HPA (Horizontal Pod Autoscaler)** for auto-scaling
- **ResourceQuota & LimitRange** for QoS control
- **Affinity rules** for workload scheduling
- **NetworkPolicies** for namespace-level isolation
- **SecurityContext** to restrict container privileges

---

## 🧱 Terraform Modules

Terraform is structured in reusable modules:
- `ressource_group` → Creates the resource group  
- `network` → Defines virtual network & subnets  
- `subnet` → Creates isolated subnets  
- `NSG` → Manages network security groups  
- `load_balancer` → Configures Azure Load Balancer  
- `compute` → Creates VM instances (masters & workers)  

Each module exports its outputs for Ansible to consume.

---

## ⚡ Ansible Automation

Ansible is responsible for:
- Installing Kubernetes components (Kubeadm, Kubelet, Kubectl)
- Setting up master and worker nodes
- Installing Helm & Metrics-server
- Deploying the application
- Handling Blue-Green deployments for production

---

## 💡 Key Features

- ✅ Fully automated multi-environment CI/CD  
- ✅ Infrastructure as Code (Terraform + Ansible)  
- ✅ Secure, isolated Kubernetes setup  
- ✅ Blue-Green deployment strategy  
- ✅ Real-time scaling via HPA  
- ✅ Bare-metal Kubernetes cluster on Azure  

---

## 👨‍💻 Author

**Aymen Mechida**  
DevOps Engineer | Cloud & Automation Enthusiast 🌍  
GitHub: [github.com/AymenMechida](https://github.com/AymenMechida)  
LinkedIn: [linkedin.com/in/aymenmechida](https://linkedin.com/in/aymenmechida)

---

## 🧾 License

This project is shared for **showcase and educational purposes**.  
Feel free to explore, fork, and contribute responsibly.