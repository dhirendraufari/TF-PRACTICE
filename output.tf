output "rgname" {
  value = { for k, v in azurerm_resource_group.rgs : k => v.name }
}

output "rglocation" {
  value = { for k, v in azurerm_resource_group.rgs : k => v.location }
}

output "rg_ids" {
    value = { for k, v in azurerm_resource_group.rgs : k => v.id }
}