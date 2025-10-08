variable "vnet_name" {
  description = "Name of the vnet"
  type        = string
}

variable "location" {
  type = string
}

variable "rg_name" {
  description = "Name of the RG"
  type        = string
}

variable "vnet_cidr" {
  type = string
}

variable "subnets" {
  description = "Map of subnet"
  type = map(object({
    name = string
    cidr = string
  }))
}