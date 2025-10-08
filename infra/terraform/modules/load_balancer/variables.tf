variable "lb_name" {
  type        = string
  description = "Load balancer name"
}

variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "frontend_vms" {
  type = map(object({
    nic_id         = string
    ip_config_name = string
  }))
  description = "Map of frontend VMs to attach to LB backend pool"
}

variable "tags" {
  type    = map(string)
  default = {}
}