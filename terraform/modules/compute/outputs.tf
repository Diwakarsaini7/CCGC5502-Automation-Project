output "vm_ids" {
  description = "IDs of the virtual machines"
  value       = azurerm_linux_virtual_machine.vm[*].id
}

output "vm_names" {
  description = "Names of the virtual machines"
  value       = azurerm_linux_virtual_machine.vm[*].name
}

output "public_ips" {
  description = "Public IP addresses of VMs"
  value       = azurerm_public_ip.vm[*].ip_address
}

output "private_ips" {
  description = "Private IP addresses of VMs"
  value       = azurerm_network_interface.vm[*].private_ip_address
}

output "network_interface_ids" {
  description = "Network interface IDs"
  value       = azurerm_network_interface.vm[*].id
}

output "ssh_private_key" {
  description = "SSH private key"
  value       = tls_private_key.ssh.private_key_pem
  sensitive   = true
}
