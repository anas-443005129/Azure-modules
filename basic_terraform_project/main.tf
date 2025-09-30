provider "azurerm" {
  features {}
}

# Resource Group module
module "resource_groups" {
  source              = "./modules/resource_group"
  resource_group_name = var.resource_group_name
  locations           = var.locations
}

# Acr module
module "acr" {
  source          = "./modules/acr"
  acr_name        = var.acr_name
  acr_sku         = var.acr_sku
  resource_groups = module.resource_groups.resource_groups

}
module "vnets" {
  source  = "Azure/vnet/azurerm"
  version = "5.0.1"

  for_each = module.resource_groups.resource_groups

  resource_group_name = each.value.name
  vnet_name           = each.value.name
  # if needed by your version:
  vnet_location = each.value.location

  address_space = [
    "10.${100 + index(keys(module.resource_groups.resource_groups), each.key)}.0.0/16"
  ]

  # Subnets (lists must be same length, names align with prefixes)
  subnet_names = [
    "subnet-webans",
    "subnet-dbans"
  ]

  subnet_prefixes = [
    "10.${100 + index(keys(module.resource_groups.resource_groups), each.key)}.1.0/24",
    "10.${100 + index(keys(module.resource_groups.resource_groups), each.key)}.1.0/24"
  ]
}
