module "rgs" {
  source     = "./modules/rg"
  rg_details = var.rg_details
}

variable "rg_details" {
  type = map(object({
    name     = string
    location = optional(string)
  }))
}

# variable "common_location" {
#   type    = string
#   default = "UK South"
# }

variable "vnet_details" {
  type = map(object({
    name          = string
    address_space = list(string)
    rgname        = optional(string)
    location      = optional(string)
  }))
}


module "vnets" {
  source = "./modules/vnet"
  vnet_details = { for k, v in var.vnet_details : k => merge(v, {
    rgname   = module.rgs.rgname[v.rgname],
    location = module.rgs.rglocation[v.rgname]
    })
  }
}

module "subnets" {
  depends_on = [module.vnets]
  source     = "./modules/subnet"
  subnet_details = { for k, v in var.subnet_details : k => merge(v, {
    rgname   = coalesce(v.rgname, var.common_rg_name),
    vnetname = coalesce(v.vnetname, var.common_vnet_name)
    })
  }
}

variable "common_vnet_name" {
  type    = string
  default = "vnet1"
}
variable "common_rg_name" {
  type    = string
  default = "rg1"
}

variable "subnet_details" {
  type = map(object({

    rgname           = optional(string)
    vnetname         = optional(string)
    address_prefixes = optional(list(string))
  }))
}
