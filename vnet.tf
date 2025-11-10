resource "azurerm_virtual_network" "vnets" {
  for_each            = var.vnet_details
  name                = each.value.name
  address_space       = each.value.address_space
  location            = each.value.location
  resource_group_name = each.value.rgname

}

output "vnet_name" {
  value = { for k, v in azurerm_virtual_network.vnets : k => v.name }
}

variable "vnet_details" {
  type = map(object({
    name          = string
    address_space = list(string)
    rgname        = string
    location      = string
  }))
}
