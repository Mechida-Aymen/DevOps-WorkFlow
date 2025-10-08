locals {
  prod_client_vms = {
    "client-vm1" = "client-vm1-public-ip"
    "client-vm2" = "client-vm2-public-ip"
  }
  dev_client_vms = {
    "dev-client-vm1" = "dev-client-vm1-public-ip"
  }

  prod_backend_vms = {
    "backend-vm1" = "backend-vm1-public-ip"
    "backend-vm2" = "backend-vm2-public-ip"
  }
  dev_backend_vms = {
    "backend1" = "backend1-public-ip"
  }

  cp_vms = {
    "cp-vm1" = "cp-vm1-public-ip"
  }
}