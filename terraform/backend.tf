terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state-3943"
    storage_account_name = "sttfstate3943"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}
