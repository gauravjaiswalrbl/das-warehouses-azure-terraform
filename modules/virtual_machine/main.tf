# ============================================================
# Module: Virtual Machine (Application Tier)
# Hosts the DAS Warehouse application workload
# ============================================================

# Network Interface
resource "azurerm_network_interface" "this" {
  name                = "${var.vm_name}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

# Linux Virtual Machine
resource "azurerm_linux_virtual_machine" "this" {
  name                  = var.vm_name
  location              = var.location
  resource_group_name   = var.resource_group_name
  size                  = var.vm_size
  admin_username        = var.admin_username
  tags                  = var.tags

  network_interface_ids = [azurerm_network_interface.this.id]

  admin_ssh_key {
    username   = var.admin_username
    public_key = file("~/.ssh/id_rsa.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = 64
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  # Bootstrap script to install required packages on VM startup
  custom_data = base64encode(<<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    systemctl enable nginx
    systemctl start nginx
    echo "DAS Warehouse App Server Ready" > /var/www/html/index.html
  EOF
  )
}

# Variables
variable "resource_group_name" { type = string }
variable "location"            { type = string }
variable "vm_name"             { type = string }
variable "vm_size"             { type = string }
variable "admin_username"      { type = string }
variable "subnet_id"           { type = string }
variable "tags"                { type = map(string) }

# Outputs
output "vm_name"    { value = azurerm_linux_virtual_machine.this.name }
output "private_ip" { value = azurerm_network_interface.this.private_ip_address }
