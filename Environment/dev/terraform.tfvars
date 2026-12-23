dev_Rgs = {
  dev_Rg1 = {
    name     = "dev-rg-02"
    location = "east us"
  }
}

dev_Vnets = {
  dev_vnet1 = {
    name                = "dev-vnet-01"
    location            = "east us"
    resource_group_name = "dev-rg-02"
    address_space       = ["10.15.0.0/16"]
  }
}

dev_Subnets = {
  dev_fronted_subnet1 = {
    name                 = "fronted-dev-subnet-01"
    resource_group_name  = "dev-rg-02"
    virtual_network_name = "dev-vnet-01"
    address_prefixes     = ["10.15.1.0/24"]
  }
  # backend_subnet2 = {
  #   name                 = "backend-dev-subnet-01"
  #   resource_group_name  = "dev-rg-02"
  #   virtual_network_name = "dev-vnet-01"
  #   address_prefixes     = ["10.15.2.0/24"]
  # }
  # database_subnet3 = {
  #   name                 = "database-dev-subnet-01"
  #   resource_group_name  = "dev-rg-02"
  #   virtual_network_name = "dev-vnet-01"
  #   address_prefixes     = ["10.15.3.0/24"]
  # }
}

dev_Pips = {
  dev_pip1 = {
    name                = "dev-pip-01"
    location            = "east us"
    resource_group_name = "dev-rg-02"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  #   pip2 = {
  #   name                = "dev-pip-02"
  #   location            = "east us"
  #   resource_group_name = "dev-rg-02"
  #   allocation_method   = "Static"
  #   sku                 = "Standard"
  # }
}


dev_Vms = {
  dev_fronted_vm1 = {
    name                = "fronted-ngnix-vm-dev"
    resource_group_name = "dev-rg-02"
    location            = "east us"
    size                = "Standard_D2lds_v7"
    admin_username      = "adminuser"
    nic_name            = "fronted_nic_vm_dev"
    username            = "adminuser"
    admin_password      = "devops@123"
  }
  # backend_vm2 = {
  #   name                = "backend-ngnix-vm"
  #   resource_group_name = "dev-rg-02"
  #   location            = "east us"
  #   size                = "Standard_D2s_v5"
  #   admin_username      = "adminuser"
  #   nic_name            = "backend_nic_vm"
  #   username            = "adminuser"
  #   admin_password      = "devops@321"
  # }
  # database_vm3 = {
  #   name                = "database-ngnix-vm"
  #   resource_group_name = "dev-rg-02"
  #   location            = "east us"
  #   size                = "Standard_D2s_v5"
  #   admin_username      = "adminuser"
  #   nic_name            = "database_nic_vm"
  #   username            = "adminuser"
  #   admin_password      = "devops@123"
  # }
}
dev_Nics = {
  dev_fronted_nic1 = {
    name                          = "fronted_nic_vm_dev"
    location                      = "east us"
    resource_group_name           = "dev-rg-02"
    pip_name                      = "dev-pip-01"
    private_ip_address_allocation = "Dynamic"
    virtual_network_name          = "dev-vnet-01"
    subnets_name                  = "fronted-dev-subnet-01"
  }
  # backend_nic2 = {
  #   name                          = "backend_nic_vm"
  #   location                      = "east us"
  #   resource_group_name           = "dev-rg-02"
  #   private_ip_address_allocation = "Dynamic"
  #   virtual_network_name          = "dev-vnet-01"
  #   subnets_name                  = "backend-dev-subnet-01"
  #   pip_name                = "dev-pip-01"
  # }
  # database_nic3 = {
  #   name                          = "database_nic_vm"
  #   location                      = "east us"
  #   resource_group_name           = "dev-rg-02"
  #   private_ip_address_allocation = "Dynamic"
  #   virtual_network_name          = "dev-vnet-01"
  #   subnets_name                  = "database-dev-subnet-01"
  #   pip_name                = "dev-pip-01"
  # #  nsg_name                = "fronted_nsg"
  # }
}

# Nsg = {
#   nsg1={
#   name                = "fronted_nsg_dev"
#   location            = "east us"
#   resource_group_name = "dev-rg-02"
#   }
# }