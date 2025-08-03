locals {
  common_tags = {
    Project        = "CCGC 5502 Automation Project"
    Name           = "Diwakar.saini"
    ExpirationDate = "2024-12-31"
    Environment    = "Project"
  }
}

resource "azurerm_resource_group" "main" {
  name     = "rg-3943-project"
  location = var.location
  tags     = local.common_tags
}

module "networking" {
  source              = "./modules/networking"
  resource_group_name = azurerm_resource_group.main.name
  location           = azurerm_resource_group.main.location
  humber_id          = var.humber_id
  tags               = local.common_tags
}

module "storage" {
  source              = "./modules/storage"
  resource_group_name = azurerm_resource_group.main.name
  location           = azurerm_resource_group.main.location
  humber_id          = var.humber_id
  tags               = local.common_tags
}

module "compute" {
  source              = "./modules/compute"
  resource_group_name = azurerm_resource_group.main.name
  location           = azurerm_resource_group.main.location
  humber_id          = var.humber_id
  subnet_id          = module.networking.subnet_id
  admin_username     = var.admin_username
  vm_size           = var.vm_size
  storage_account_name = module.storage.storage_account_name
  tags              = local.common_tags
}

module "loadbalancer" {
  source              = "./modules/loadbalancer"
  resource_group_name = azurerm_resource_group.main.name
  location           = azurerm_resource_group.main.location
  humber_id          = var.humber_id
  subnet_id          = module.networking.subnet_id
  vm_ids             = module.compute.vm_ids
  network_interface_ids = module.compute.network_interface_ids
  tags               = local.common_tags
}

#resource "null_resource" "ansible_provisioner" {
 # depends_on = [module.compute, module.loadbalancer]
  
  #provisioner "local-exec" {
    #command = <<-EOT
   #   sleep 120
     # cd ../ansible
      #ansible-playbook -i inventory.ini 3943-playbook.yml
    #EOT
    #working_dir = path.module
  #}
  
  #triggers = {
   # vm_ids = join(",", module.compute.vm_ids)
  #}
#}
