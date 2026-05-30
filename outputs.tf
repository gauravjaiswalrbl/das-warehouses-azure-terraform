# ============================================================
# Root Outputs
# ============================================================

output "resource_group_name" {
  description = "Name of the provisioned Resource Group"
  value       = module.resource_group.name
}

output "virtual_machine_name" {
  description = "Name of the provisioned Virtual Machine"
  value       = module.virtual_machine.vm_name
}

output "virtual_machine_private_ip" {
  description = "Private IP address of the VM"
  value       = module.virtual_machine.private_ip
}

output "storage_account_name" {
  description = "Name of the provisioned Storage Account"
  value       = module.storage.storage_account_name
}

output "blob_containers" {
  description = "List of Blob Storage containers created"
  value       = module.storage.container_names
}

output "vnet_name" {
  description = "Name of the Virtual Network"
  value       = module.networking.vnet_name
}
