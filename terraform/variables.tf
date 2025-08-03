variable "humber_id" {
  description = "Last 4 digits of Humber ID"
  type        = string
  default     = "3943"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Canada Central"
}

variable "admin_username" {
  description = "Admin username for VMs"
  type        = string
  default     = "azureuser"
}

variable "vm_size" {
  description = "VM size"
  type        = string
  default     = "Standard_B1ms"
}
