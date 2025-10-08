terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "terraformstate-crud-app"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}

module "app_ressource_group" {
  source   = "./modules/ressource_group"
  rg_name  = "rg-3tier"
  location = "eastus"
}

module "app_network" {
  source    = "./modules/network"
  rg_name   = module.app_ressource_group.rg_name
  location  = module.app_ressource_group.location
  vnet_name = "myapp"
  vnet_cidr = "10.0.0.0/16"

  subnets = {
    control_plane = { name = "control-plane-subnet", cidr = "10.0.1.0/24" }
    client        = { name = "client-subnet", cidr = "10.0.2.0/24" }
    backend       = { name = "backend-subnet", cidr = "10.0.3.0/24" }
    database      = { name = "db-subnet", cidr = "10.0.4.0/24" }
  }
}

#nsgs
module "app_client_nsg" {
  source              = "./modules/NSG"
  nsg_name            = "client-nsg"
  location            = module.app_ressource_group.location
  resource_group_name = module.app_ressource_group.rg_name
  rules               = local.frontend_rules
}

module "app_Back_nsg" {
  source              = "./modules/NSG"
  nsg_name            = "back-nsg"
  location            = module.app_ressource_group.location
  resource_group_name = module.app_ressource_group.rg_name
  rules               = local.backend_rules
}

module "app_db_nsg" {
  source              = "./modules/NSG"
  nsg_name            = "db-nsg"
  location            = module.app_ressource_group.location
  resource_group_name = module.app_ressource_group.rg_name
  rules               = local.db_rules
}

module "app_cp_nsg" {
  source              = "./modules/NSG"
  nsg_name            = "cp-nsg"
  location            = module.app_ressource_group.location
  resource_group_name = module.app_ressource_group.rg_name
  rules               = local.control_plane_rules
}
#end nsgs

#link nsgs with subnets
resource "azurerm_subnet_network_security_group_association" "cp_assoc" {
  subnet_id                 = module.app_network.subnet_ids["control_plane"]
  network_security_group_id = module.app_cp_nsg.nsg_id
}

resource "azurerm_subnet_network_security_group_association" "client_assoc" {
  subnet_id                 = module.app_network.subnet_ids["client"]
  network_security_group_id = module.app_client_nsg.nsg_id
}

resource "azurerm_subnet_network_security_group_association" "backend_assoc" {
  subnet_id                 = module.app_network.subnet_ids["backend"]
  network_security_group_id = module.app_Back_nsg.nsg_id
}

resource "azurerm_subnet_network_security_group_association" "db_assoc" {
  subnet_id                 = module.app_network.subnet_ids["database"]
  network_security_group_id = module.app_db_nsg.nsg_id
}
#end link nsgs with subnets

module "prod_client_vms" {
  source = "./modules/compute"

  for_each = local.prod_client_vms

  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "prod"
    role        = "client"
  }

  # Public IP
  public_ip_name              = each.value
  public_ip_allocation_method = "Dynamic"
  public_ip_sku               = "Standard"
  assign_public_ip            = true

  # NIC
  nic_name              = "${each.key}-nic"
  subnet_id             = module.app_network.subnet_ids["client"]
  ip_config_name        = "internal"
  private_ip_allocation = "Dynamic"

  # VM
  vm_name             = each.key
  vm_size             = "Standard_B2s"
  admin_username      = "azureuser"
  ssh_public_key_path = "~/.ssh/id_rsa.pub"

  # OS disk
  os_disk_name                 = "${each.key}-osdisk"
  os_disk_caching              = "ReadWrite"
  os_disk_storage_account_type = "Standard_LRS"
  os_disk_size_gb              = 30
}

module "dev_client_vms" {
  source = "./modules/compute"

  for_each = local.dev_client_vms

  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "dev"
    role        = "client"
  }

  # Public IP
  public_ip_name              = each.value
  public_ip_allocation_method = "Dynamic"
  public_ip_sku               = "Standard"
  assign_public_ip            = true

  # NIC
  nic_name              = "${each.key}-nic"
  subnet_id             = module.app_network.subnet_ids["client"]
  ip_config_name        = "internal"
  private_ip_allocation = "Dynamic"

  # VM
  vm_name             = each.key
  vm_size             = "Standard_B2s"
  admin_username      = "azureuser"
  ssh_public_key_path = "~/.ssh/id_rsa.pub"

  # OS disk
  os_disk_name                 = "${each.key}-osdisk"
  os_disk_caching              = "ReadWrite"
  os_disk_storage_account_type = "Standard_LRS"
  os_disk_size_gb              = 30
}

module "prod_backend_vms" {
  source = "./modules/compute"

  for_each = local.prod_backend_vms

  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "prod"
    role        = "backend"
  }

  # Public IP
  public_ip_name              = each.value
  public_ip_allocation_method = "Dynamic"
  public_ip_sku               = "Standard"
  assign_public_ip            = true

  # NIC
  nic_name              = "${each.key}-nic"
  subnet_id             = module.app_network.subnet_ids["backend"]
  ip_config_name        = "internal"
  private_ip_allocation = "Dynamic"

  # VM
  vm_name             = each.key
  vm_size             = "Standard_D2s"
  admin_username      = "azureuser"
  ssh_public_key_path = "~/.ssh/id_rsa.pub"

  # OS disk
  os_disk_name                 = "${each.key}-osdisk"
  os_disk_caching              = "ReadWrite"
  os_disk_storage_account_type = "Standard_LRS"
  os_disk_size_gb              = 30
}

module "dev_backend_vms" {
  source = "./modules/compute"

  for_each = local.dev_backend_vms

  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "dev"
    role        = "backend"
  }

  # Public IP
  public_ip_name              = each.value
  public_ip_allocation_method = "Dynamic"
  public_ip_sku               = "Standard"
  assign_public_ip            = true

  # NIC
  nic_name              = "${each.key}-nic"
  subnet_id             = module.app_network.subnet_ids["backend"]
  ip_config_name        = "internal"
  private_ip_allocation = "Dynamic"

  # VM
  vm_name             = each.key
  vm_size             = "Standard_D2s"
  admin_username      = "azureuser"
  ssh_public_key_path = "~/.ssh/id_rsa.pub"

  # OS disk
  os_disk_name                 = "${each.key}-osdisk"
  os_disk_caching              = "ReadWrite"
  os_disk_storage_account_type = "Standard_LRS"
  os_disk_size_gb              = 30
}

module "prod_db_vm" {
  source = "./modules/compute"

  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "prod"
    role        = "DB"
  }

  # Public IP
  public_ip_name              = "prod-db-vm-public-ip"
  public_ip_allocation_method = "Dynamic"
  public_ip_sku               = "Standard"
  assign_public_ip            = true

  # NIC
  nic_name              = "prod-db-vm-nic"
  subnet_id             = module.app_network.subnet_ids["database"]
  ip_config_name        = "internal"
  private_ip_allocation = "Dynamic"

  # VM
  vm_name             = "prod-db-vm"
  vm_size             = "Standard_E2s v3"
  admin_username      = "azureuser"
  ssh_public_key_path = "~/.ssh/id_rsa.pub"

  # OS disk
  os_disk_name                 = "prod-db-vm-osdisk"
  os_disk_caching              = "ReadWrite"
  os_disk_storage_account_type = "Standard_LRS"
  os_disk_size_gb              = 30
}

module "dev_db_vm" {
  source = "./modules/compute"

  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "dev"
    role        = "DB"
  }

  # Public IP
  public_ip_name              = "dev-db-vm-public-ip"
  public_ip_allocation_method = "Dynamic"
  public_ip_sku               = "Standard"
  assign_public_ip            = true

  # NIC
  nic_name              = "dev-db-vm-nic"
  subnet_id             = module.app_network.subnet_ids["database"]
  ip_config_name        = "internal"
  private_ip_allocation = "Dynamic"

  # VM
  vm_name             = "dev-db-vm"
  vm_size             = "Standard_E2s v3"
  admin_username      = "azureuser"
  ssh_public_key_path = "~/.ssh/id_rsa.pub"

  # OS disk
  os_disk_name                 = "dev-db-vm-osdisk"
  os_disk_caching              = "ReadWrite"
  os_disk_storage_account_type = "Standard_LRS"
  os_disk_size_gb              = 30
}


module "cp_vms" {
  source = "./modules/compute"

  for_each = local.cp_vms

  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "prod"
    role        = "Backend"
  }

  # Public IP
  public_ip_name              = each.value
  public_ip_allocation_method = "Dynamic"
  public_ip_sku               = "Standard"
  assign_public_ip            = true

  # NIC
  nic_name              = "${each.key}-nic"
  subnet_id             = module.app_network.subnet_ids["control_plane"]
  ip_config_name        = "internal"
  private_ip_allocation = "Dynamic"

  # VM
  vm_name             = each.key
  vm_size             = "Standard_D2s"
  admin_username      = "azureuser"
  ssh_public_key_path = "~/.ssh/id_rsa.pub"

  # OS disk
  os_disk_name                 = "${each.key}-osdisk"
  os_disk_caching              = "ReadWrite"
  os_disk_storage_account_type = "Standard_LRS"
  os_disk_size_gb              = 30
}


module "frontend_lb" {
  source   = "./modules/load_balancer"
  lb_name  = "frontend-lb"
  rg_name  = module.app_ressource_group.rg_name
  location = module.app_ressource_group.location
  tags = {
    environment = "prod"
  }

  frontend_vms = merge(
    {
      for k, v in module.prod_client_vms :
      k => {
        nic_id         = v.nic_id
        ip_config_name = "internal"
      }
    },
    {
      for k, v in module.dev_client_vms :
      k => {
        nic_id         = v.nic_id
        ip_config_name = "internal"
      }
    }
  )
}
