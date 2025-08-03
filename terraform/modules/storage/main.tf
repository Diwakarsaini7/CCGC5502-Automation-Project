# Storage Account
resource "azurerm_storage_account" "main" {
  name                     = "st${var.humber_id}project"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  tags                     = var.tags
}

# Storage Container
resource "azurerm_storage_container" "main" {
  name                  = "vhds"
  storage_account_name  = azurerm_storage_account.main.name
  container_access_type = "private"
}

# Additional Storage Containers
resource "azurerm_storage_container" "data" {
  name                  = "data"
  storage_account_name  = azurerm_storage_account.main.name
  container_access_type = "private"
}

resource "azurerm_storage_container" "config" {
  name                  = "config"
  storage_account_name  = azurerm_storage_account.main.name
  container_access_type = "private"
}
