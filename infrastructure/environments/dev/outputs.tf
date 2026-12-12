output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "windows_instance_id" {
  value = module.windows_ec2.instance_id
}

output "windows_private_ip" {
  value = module.windows_ec2.private_ip
}

output "windows_public_ip" {
  value = module.windows_ec2.public_ip
}

output "windows_security_group_id" {
  value = module.windows_ec2.security_group_id
}