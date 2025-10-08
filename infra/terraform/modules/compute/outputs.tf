output "vm_id" {
  value = azurerm_linux_virtual_machine.this.id
}

output "vm_public_ip" {
  value = azurerm_public_ip.this.ip_address
}

output "nic_id" {
  value = azurerm_network_interface.this.id
}

output "os_disk_id" {
  value = azurerm_linux_virtual_machine.this.os_disk[0].managed_disk_id
}

output "admin_username" {
  value = azurerm_linux_virtual_machine.this.admin_username
}

output "nameVM" {
  value = azurerm_linux_virtual_machine.this.name
}