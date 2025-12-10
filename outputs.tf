
output "dev_master_public_ip" {
  value = module.dev-master.master_ip
}

output "dev_master_private_ip" {
  value = module.dev-master.master_private_ip
}

output "prod_master_public_ip" {
  value = module.prod-master.master_ip
}

output "prod_master_private_ip" {
  value = module.prod-master.master_private_ip
}
