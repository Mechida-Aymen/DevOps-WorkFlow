# Public IP for Load Balancer
resource "azurerm_public_ip" "lb" {
  name                = "${var.lb_name}-public-ip"
  resource_group_name = var.rg_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

# Load Balancer
resource "azurerm_lb" "this" {
  name                = var.lb_name
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "lb-frontend"
    public_ip_address_id = azurerm_public_ip.lb.id
  }
}

# Backend Pool
resource "azurerm_lb_backend_address_pool" "this" {
  name            = "${var.lb_name}-backend-pool"
  loadbalancer_id = azurerm_lb.this.id
}

# Health Probe (HTTP)
resource "azurerm_lb_probe" "http" {
  name                = "${var.lb_name}-http-probe"
  loadbalancer_id     = azurerm_lb.this.id
  protocol            = "Http"
  port                = 30080
  request_path        = "/"
  interval_in_seconds = 5
  number_of_probes    = 2
}

# Health Probe (HTTPS)
resource "azurerm_lb_probe" "https" {
  name                = "${var.lb_name}-https-probe"
  loadbalancer_id     = azurerm_lb.this.id
  protocol            = "Tcp"
  port                = 30443
  request_path        = "/"
  interval_in_seconds = 5
  number_of_probes    = 2
}

# Load Balancing Rule
resource "azurerm_lb_rule" "http" {
  name                           = "${var.lb_name}-http-rule"
  loadbalancer_id                = azurerm_lb.this.id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 30080
  frontend_ip_configuration_name = "lb-frontend"
  backend_address_pool_ids       = azurerm_lb_backend_address_pool.this.id
  probe_id                       = azurerm_lb_probe.http.id
}

# Attach frontend VMs to backend pool
resource "azurerm_network_interface_backend_address_pool_association" "frontend_vms" {
  for_each                = var.frontend_vms
  network_interface_id    = each.value.nic_id
  ip_configuration_name   = each.value.ip_config_name
  backend_address_pool_id = azurerm_lb_backend_address_pool.this.id
}