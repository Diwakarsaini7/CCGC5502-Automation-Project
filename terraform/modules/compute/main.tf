# SSH Key for VMs
resource "tls_private_key" "ssh" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Public IPs for VMs
resource "azurerm_public_ip" "vm" {
  count               = 3
  name                = "pip-vm${count.index + 1}-${var.humber_id}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

# Network Interfaces for VMs
resource "azurerm_network_interface" "vm" {
  count               = 3
  name                = "nic-vm${count.index + 1}-${var.humber_id}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.vm[count.index].id
  }
}

# Managed Disks for VMs (10GB data disks)
resource "azurerm_managed_disk" "data" {
  count                = 3
  name                 = "disk-data-vm${count.index + 1}-${var.humber_id}"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 10
  tags                 = var.tags
}

# Linux Virtual Machines
resource "azurerm_linux_virtual_machine" "vm" {
  count               = 3
  name                = "vm${count.index + 1}-${var.humber_id}"
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = var.vm_size
  admin_username      = var.admin_username
  tags                = var.tags

  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.vm[count.index].id,
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = tls_private_key.ssh.public_key_openssh
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }
}

# Attach data disks to VMs
resource "azurerm_virtual_machine_data_disk_attachment" "data" {
  count              = 3
  managed_disk_id    = azurerm_managed_disk.data[count.index].id
  virtual_machine_id = azurerm_linux_virtual_machine.vm[count.index].id
  lun                = "10"
  caching            = "ReadWrite"
}

# Generate inventory file for Ansible
resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/inventory.tpl", {
    vms = [
      for i in range(3) : {
        name       = azurerm_linux_virtual_machine.vm[i].name
        public_ip  = azurerm_public_ip.vm[i].ip_address
        private_ip = azurerm_network_interface.vm[i].private_ip_address
      }
    ]
    admin_username = var.admin_username
    ssh_private_key = tls_private_key.ssh.private_key_pem
  })
  filename = "${path.root}/../ansible/inventory.ini"
}

# Save SSH private key
resource "local_file" "ssh_private_key" {
  content         = tls_private_key.ssh.private_key_pem
  filename        = "${path.root}/../ansible/ssh_private_key.pem"
  file_permission = "0600"
}

# Availability Set
resource "azurerm_availability_set" "main" {
  name                = "avset-${var.humber_id}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

# Additional storage containers
resource "azurerm_storage_container" "scripts" {
  name                  = "scripts"
  storage_account_name  = var.storage_account_name
  container_access_type = "private"
}

resource "azurerm_storage_container" "backups" {
  name                  = "backups" 
  storage_account_name  = var.storage_account_name
  container_access_type = "private"
}

resource "azurerm_storage_container" "logs" {
  name                  = "logs"
  storage_account_name  = var.storage_account_name
  container_access_type = "private"
}

# VM Extension for monitoring
resource "azurerm_virtual_machine_extension" "monitoring" {
  count                = 3
  name                 = "monitoring-${count.index + 1}"
  virtual_machine_id   = azurerm_linux_virtual_machine.vm[count.index].id
  publisher            = "Microsoft.Azure.Extensions"
  type                 = "CustomScript"
  type_handler_version = "2.1"

  settings = <<SETTINGS
    {
        "commandToExecute": "echo 'Monitoring extension installed'"
    }
SETTINGS

  tags = var.tags
}
