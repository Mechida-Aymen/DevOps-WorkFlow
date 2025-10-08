variable "rg_name" { type = string }
variable "location" { type = string }
variable "tags" {
  type    = map(string)
  default = {}
}


variable "public_ip_name" { type = string }
variable "public_ip_allocation_method" {
  type    = string
  default = "Static"
}
variable "public_ip_sku" {
  type    = string
  default = "Standard"
}
variable "assign_public_ip" {
  type    = bool
  default = true
}

variable "nic_name" { type = string }
variable "subnet_id" { type = string }
variable "ip_config_name" {
  type    = string
  default = "internal"
}
variable "private_ip_allocation" {
  type    = string
  default = "Dynamic"
}

variable "vm_name" { type = string }
variable "vm_size" {
  type    = string
  default = "Standard_B1s"
}
variable "admin_username" {
  type    = string
  default = "azureuser"
}
variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/id_rsa.pub"
}

variable "os_disk_name" {
  type    = string
  default = null
}
variable "os_disk_caching" {
  type    = string
  default = "ReadWrite"
}
variable "os_disk_storage_account_type" {
  type    = string
  default = "Standard_LRS"
}
variable "os_disk_size_gb" {
  type    = number
  default = 30
}

