rg_details = {
  rg1 = {
    name     = "rg-one"
    location = "East US"

  }
  rg2 = {
    name     = "rg-two"
    location = "West US"
  }
}

vnet_details = {
  "vnet1" = {
    name          = "vnet-one"
    address_space = ["10.0.0.0/16"]
    rgname        = "rg1"
  }
}

subnet_details = {
  frontend_subnet = {
    address_prefixes = ["10.0.1.0/24"]
    
  }
  backend_subnet = {
    address_prefixes = ["10.0.2.0/24"]
    
  }
}
