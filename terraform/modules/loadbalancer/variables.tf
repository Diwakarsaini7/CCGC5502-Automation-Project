variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "humber_id" {
  description = "Last 4 digits of Humber ID"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet"
  type        = string
}

variable "vm_ids" {
  description = "IDs of the virtual machines"
  type        = list(string)
}

variable "network_interface_ids" {
  description = "Network interface IDs of VMs"
  type        = list(string)
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
}
