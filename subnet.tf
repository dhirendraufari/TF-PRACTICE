resource "azurerm_subnet" "subnets" {
  for_each             = var.subnet_details
  name                 = each.key
  resource_group_name  = each.value.rgname
  virtual_network_name = each.value.vnetname
  address_prefixes     = each.value.address_prefixes

}

variable "subnet_details" {
  type = map(object({
    rgname           = string
    vnetname         = string
    address_prefixes = list(string)
  }))
}
