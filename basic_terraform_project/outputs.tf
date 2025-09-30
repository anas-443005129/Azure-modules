# Resource Groups created in each location
output "resource_groups" {
  description = "Resource groups by region"
  value       = module.resource_groups.resource_groups
}

# ACR login servers
output "acr_login_servers" {
  description = "ACR login servers by region"
  value       = module.acr.acr_login_servers
}

# ACR admin usernames
output "acr_admin_usernames" {
  description = "ACR admin usernames by region"
  value       = module.acr.acr_admin_usernames
}

# ACR admin passwords (sensitive)
output "acr_admin_passwords" {
  description = "ACR admin passwords by region"
  value       = module.acr.acr_admin_passwords
  sensitive   = true
}

output "vnet_ids" {
  description = "IDs of the created VNets by location"
  value       = { for loc, vnet in module.vnets : loc => vnet.vnet_id }
}