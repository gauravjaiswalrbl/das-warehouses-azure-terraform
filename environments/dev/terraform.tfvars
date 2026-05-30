# ============================================================
# Environment: Development
# ============================================================

environment        = "dev"
location           = "East US"
project_prefix     = "daswarehouse"
vm_size            = "Standard_B2s"
admin_username     = "azureadmin"

vnet_address_space = ["10.0.0.0/16"]

subnets = {
  app-subnet = { address_prefix = "10.0.1.0/24" }
  db-subnet  = { address_prefix = "10.0.2.0/24" }
}

blob_containers = ["inventory-data", "operational-logs"]
