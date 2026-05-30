# 🏭 DAS Warehouse — Azure Infrastructure with Terraform

> **Cloud Migration Project** | On-Premise → Microsoft Azure  
> Provisioned using **Terraform (IaC)** with **CI/CD via GitHub Actions + Azure DevOps**

---

## 📌 Project Overview

This project provisions the complete **3-tier Azure infrastructure** for a **Distributed Antenna System (DAS) Warehouse** client, migrated from a basic on-premise local server to a scalable, highly available Azure environment.

The client previously operated on a plain local server with no redundancy, no automated deployments, and no structured storage — leading to performance bottlenecks and data loss risk. This Terraform project solves all of that.

---

## 🏗️ Architecture — 3-Tier Design

```
┌──────────────────────────────────────────────────┐
│              PRESENTATION TIER                   │
│         Azure Application Gateway                │
│     (Traffic routing, Load Balancing)            │
└────────────────────┬─────────────────────────────┘
                     │
┌────────────────────▼─────────────────────────────┐
│               APPLICATION TIER                   │
│           Azure Virtual Machines                 │
│    (Warehouse App, Inventory Processing)         │
└────────────────────┬─────────────────────────────┘
                     │
┌────────────────────▼─────────────────────────────┐
│                  DATA TIER                       │
│           Azure Blob Storage                     │
│   inventory-data  │  operational-logs            │
│   (with lifecycle management policies)           │
└──────────────────────────────────────────────────┘
```

---

## 📁 Project Structure

```
das-warehouse-azure-terraform/
├── main.tf                          # Root module — calls all child modules
├── variables.tf                     # Input variable declarations
├── outputs.tf                       # Output values
├── .gitignore
│
├── modules/
│   ├── resource_group/
│   │   └── main.tf                  # Azure Resource Group
│   ├── networking/
│   │   └── main.tf                  # VNet, Subnets, NSG, App Gateway
│   ├── virtual_machine/
│   │   └── main.tf                  # Linux VM with bootstrapping
│   └── storage/
│       └── main.tf                  # Storage Account + Blob Containers + Lifecycle Policy
│
├── environments/
│   ├── dev/
│   │   └── terraform.tfvars         # Dev environment variables
│   └── prod/
│       └── terraform.tfvars         # Prod environment variables
│
└── .github/
    └── workflows/
        └── terraform.yml            # GitHub Actions CI/CD pipeline
```

---

## ☁️ Azure Resources Provisioned

| Resource | Purpose |
|---|---|
| Resource Group | Logical container for all warehouse resources |
| Virtual Network + Subnets | Isolated network with app and db subnets |
| Network Security Group | Inbound rules for HTTP, HTTPS, SSH |
| Application Gateway | Presentation tier — load balancing and routing |
| Linux Virtual Machine | Application tier — hosts warehouse workload |
| Storage Account | Data tier — structured blob storage |
| Blob Containers | `inventory-data` and `operational-logs` |
| Lifecycle Management Policy | Auto-archives and deletes old blobs |

---

## ✅ Key Problems Solved

### 1. Secure & Structured Storage
**Before:** All inventory and logs stored on a local server — no backup, no redundancy, full data loss risk.  
**After:** Azure Blob Storage with dedicated containers, soft-delete enabled, and auto-archiving lifecycle policies.

### 2. Automated Deployments
**Before:** Manual deployments onto local server — slow, error-prone, environment inconsistencies.  
**After:** CI/CD pipeline via GitHub Actions triggers automated Terraform plan and apply on every push to `main`.

---

## 🚀 How to Deploy

### Prerequisites
- Terraform >= 1.3.0
- Azure CLI installed and logged in
- SSH key pair at `~/.ssh/id_rsa.pub`

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/gauravjaiswalrbl/das-warehouse-azure-terraform.git
cd das-warehouse-azure-terraform

# 2. Initialise Terraform
terraform init

# 3. Plan for Dev environment
terraform plan -var-file="environments/dev/terraform.tfvars"

# 4. Apply
terraform apply -var-file="environments/dev/terraform.tfvars"

# 5. Destroy when done
terraform destroy -var-file="environments/dev/terraform.tfvars"
```

---

## 🔐 GitHub Actions Secrets Required

Add these secrets to your GitHub repository settings:

| Secret | Description |
|---|---|
| `ARM_CLIENT_ID` | Azure Service Principal Client ID |
| `ARM_CLIENT_SECRET` | Azure Service Principal Secret |
| `ARM_SUBSCRIPTION_ID` | Azure Subscription ID |
| `ARM_TENANT_ID` | Azure Tenant ID |

---

## 👨‍💻 Author

**Gaurav Jaiswal**  
DevOps Consultant | Azure Cloud Engineer | Terraform IaC  
[GitHub](https://github.com/gauravjaiswalrbl) • [LinkedIn](https://linkedin.com/in/gaurav-jaiswal-a357a1400)
