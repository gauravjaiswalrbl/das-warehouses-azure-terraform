# ============================================================
# DAS Warehouse - Azure Infrastructure (Root Module)
# Author      : Gaurav Jaiswal
# Description : Provisions 3-tier Azure infrastructure for
#               DAS Warehouse cloud migration project
# ============================================================

terraform {
  required_version = ">= 1.3.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.80"
    }
  }
}

provider "azurerm" {
  features {}
}

# ── Resource Group ──────────────────────────────────────────
module "resource_group" {
  source   = "./modules/resource_group"
  name     = "${var.project_prefix}-${var.environment}-rg"
  location = var.location
  tags     = local.common_tags
}

# ── Networking ───────────────────────────────────────────────
module "networking" {
  source              = "./modules/networking"
  resource_group_name = module.resource_group.name
  location            = var.location
  vnet_name           = "${var.project_prefix}-${var.environment}-vnet"
  vnet_address_space  = var.vnet_address_space
  subnets             = var.subnets
  tags                = local.common_tags
}

# ── Virtual Machine (Application Tier) ──────────────────────
module "virtual_machine" {
  source              = "./modules/virtual_machine"
  resource_group_name = module.resource_group.name
  location            = var.location
  vm_name             = "${var.project_prefix}-${var.environment}-vm"
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  subnet_id           = module.networking.app_subnet_id
  tags                = local.common_tags
}

# ── Storage Account (Data Tier) ──────────────────────────────
module "storage" {
  source              = "./modules/storage"
  resource_group_name = module.resource_group.name
  location            = var.location
  storage_account_name = lower("${var.project_prefix}${var.environment}sa")
  containers          = var.blob_containers
  tags                = local.common_tags
}

# ── Local Values ─────────────────────────────────────────────
locals {
  common_tags = {
    Project     = "DAS-Warehouse"
    Environment = var.environment
    ManagedBy   = "Terraform"
    Owner       = "Gaurav Jaiswal"
  }
}
