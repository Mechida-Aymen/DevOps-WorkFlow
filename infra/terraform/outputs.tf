output "frontend" {
  value = merge(
    { for k, v in module.prod_client_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" },
    { for k, v in module.dev_client_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" }
  )
}

output "backend" {
  value = merge(
    { for k, v in module.prod_backend_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" },
    { for k, v in module.dev_backend_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" }
  )
}

output "db" {
  value = {
    "${module.prod_db_vm.nameVM}" = "${module.prod_db_vm.nameVM} ansible_host=${module.prod_db_vm.public_ip} ansible_user=${module.prod_db_vm.admin_username}"
    "${module.dev_db_vm.name}"    = "${module.dev_db_vm.nameVM} ansible_host=${module.dev_db_vm.public_ip} ansible_user=${module.dev_db_vm.admin_username}"
  }
}

output "cp" {
  value = {
    for k, v in module.prod_cp_vms : k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}"
  }
}


output "dev" {
  value = merge(
    { for k, v in module.dev_client_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" },
    { for k, v in module.dev_backend_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" },
    { "${module.dev_db_vm.name}" = "${module.dev_db_vm.nameVM} ansible_host=${module.dev_db_vm.public_ip} ansible_user=${module.dev_db_vm.admin_username}" }
  )
}

output "prod" {
  value = merge(
    { for k, v in module.prod_client_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" },
    { for k, v in module.prod_backend_vms :
    k => "${v.nameVM} ansible_host=${v.vm_public_ip} ansible_user=${v.admin_username}" },
    { "${module.prod_db_vm.nameVM}" = "${module.prod_db_vm.nameVM} ansible_host=${module.prod_db_vm.public_ip} ansible_user=${module.prod_db_vm.admin_username}" }
  )
}