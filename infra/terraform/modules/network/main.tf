resource "azurerm_virtual_network" "this" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.rg_name
  address_space       = [var.vnet_cidr]
}

module "subnets" {
  source      = "../subnet"
  for_each    = var.subnets
  name        = each.value.name
  rg_name     = var.rg_name
  vnet_name   = azurerm_virtual_network.this.name
  subnet_cidr = each.value.cidr
}