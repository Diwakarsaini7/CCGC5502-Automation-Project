output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "virtual_network_name" {
  description = "Name of the virtual network"
  value       = module.networking.vnet_name
}

output "subnet_name" {
  description = "Name of the subnet"
  value       = module.networking.subnet_name
}

output "vm_public_ips" {
  description = "Public IP addresses of VMs"
  value       = module.compute.public_ips
}

output "vm_private_ips" {
  description = "Private IP addresses of VMs"
  value       = module.compute.private_ips
}

output "load_balancer_public_ip" {
  description = "Public IP of load balancer"
  value       = module.loadbalancer.public_ip
}

output "load_balancer_fqdn" {
  description = "FQDN of load balancer"
  value       = module.loadbalancer.fqdn
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = module.storage.storage_account_name
}
