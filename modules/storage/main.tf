# ============================================================
# Module: Storage Account + Blob Containers (Data Tier)
# Stores DAS Warehouse inventory data and operational logs
# ============================================================

# Storage Account
resource "azurerm_storage_account" "this" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
  tags                     = var.tags

  blob_properties {
    # Soft delete for blobs — protects against accidental deletion
    delete_retention_policy {
      days = 7
    }
    # Soft delete for containers
    container_delete_retention_policy {
      days = 7
    }
  }
}

# Blob Containers (inventory-data and operational-logs)
resource "azurerm_storage_container" "this" {
  for_each              = toset(var.containers)
  name                  = each.key
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = "private"
}

# Lifecycle Management Policy
# Auto-archives logs older than 30 days to Cool tier
# Auto-deletes data older than 365 days
resource "azurerm_storage_management_policy" "this" {
  storage_account_id = azurerm_storage_account.this.id

  rule {
    name    = "archive-old-logs"
    enabled = true

    filters {
      blob_types   = ["blockBlob"]
      prefix_match = ["operational-logs/"]
    }

    actions {
      base_blob {
        tier_to_cool_after_days_since_modification_greater_than    = 30
        tier_to_archive_after_days_since_modification_greater_than = 90
        delete_after_days_since_modification_greater_than          = 365
      }
    }
  }

  rule {
    name    = "archive-old-inventory"
    enabled = true

    filters {
      blob_types   = ["blockBlob"]
      prefix_match = ["inventory-data/"]
    }

    actions {
      base_blob {
        tier_to_cool_after_days_since_modification_greater_than    = 60
        tier_to_archive_after_days_since_modification_greater_than = 180
        delete_after_days_since_modification_greater_than          = 365
      }
    }
  }
}

# Variables
variable "resource_group_name"  { type = string }
variable "location"             { type = string }
variable "storage_account_name" { type = string }
variable "containers"           { type = list(string) }
variable "tags"                 { type = map(string) }

# Outputs
output "storage_account_name" { value = azurerm_storage_account.this.name }
output "container_names"      { value = [for c in azurerm_storage_container.this : c.name] }
output "primary_blob_endpoint" { value = azurerm_storage_account.this.primary_blob_endpoint }
