# ============================================================
# Root Variables
# ============================================================

variable "project_prefix" {
  description = "Short prefix used for all resource names"
  type        = string
  default     = "daswarehouse"
}

variable "environment" {
  description = "Deployment environment (dev / prod)"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "East US"
}

variable "vm_size" {
  description = "Azure VM SKU size"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Admin username for the Virtual Machine"
  type        = string
  default     = "azureadmin"
}

variable "vnet_address_space" {
  description = "Address space for the Virtual Network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "Map of subnets to create inside the VNet"
  type = map(object({
    address_prefix = string
  }))
  default = {
    app-subnet = { address_prefix = "10.0.1.0/24" }
    db-subnet  = { address_prefix = "10.0.2.0/24" }
  }
}

variable "blob_containers" {
  description = "List of Blob Storage containers to create"
  type        = list(string)
  default     = ["inventory-data", "operational-logs"]
}
