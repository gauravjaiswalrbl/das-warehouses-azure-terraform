# ============================================================
# Environment: Production
# ============================================================

environment        = "prod"
location           = "East US"
project_prefix     = "daswarehouse"
vm_size            = "Standard_D4s_v3"
admin_username     = "azureadmin"

vnet_address_space = ["10.1.0.0/16"]

subnets = {
  app-subnet = { address_prefix = "10.1.1.0/24" }
  db-subnet  = { address_prefix = "10.1.2.0/24" }
}

blob_containers = ["inventory-data", "operational-logs"]
