output "load_balancer_id" {
  description = "ID of the load balancer"
  value       = azurerm_lb.main.id
}

output "public_ip" {
  description = "Public IP address of load balancer"
  value       = azurerm_public_ip.lb.ip_address
}

output "fqdn" {
  description = "FQDN of load balancer"
  value       = azurerm_public_ip.lb.fqdn
}

output "backend_pool_id" {
  description = "ID of the backend address pool"
  value       = azurerm_lb_backend_address_pool.main.id
}
