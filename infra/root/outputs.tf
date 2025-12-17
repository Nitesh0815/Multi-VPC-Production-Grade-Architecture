output "website_url" {
  value = "http://${module.compute.alb_dns_name}"
}

output "bastion_ip" {
  value = module.compute.bastion_public_ip
}