qa_Rgs = {
  qa_Rg1 = {
    name     = "qa-rg-02"
    location = "west us"
  }
}

qa_Vnets = {
  qa_vnet1 = {
    name                = "qa-vnet-01"
    location            = "west us"
    resource_group_name = "qa-rg-02"
    address_space       = ["10.17.0.0/16"]
  }
}

qa_Subnets = {
  qa_fronted_subnet1 = {
    name                 = "fronted-qa-subnet-01"
    resource_group_name  = "qa-rg-02"
    virtual_network_name = "qa-vnet-01"
    address_prefixes     = ["10.17.1.0/24"]
  }
}

qa_Pips = {
  qa_pip1 = {
    name                = "qa-pip-01"
    location            = "west us"
    resource_group_name = "qa-rg-02"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}


qa_Vms = {
  qa_fronted_vm1 = {
    name                = "fronted-ngnix-vm-qa"
    resource_group_name = "qa-rg-02"
    location            = "west us"
    size                = "Standard_D2lds_v7"
    admin_username      = "adminuser"
    nic_name            = "fronted_nic_vm_qa"
    username            = "adminuser"
    admin_password      = "qaops@123"
  }
}
qa_Nics = {
  qa_fronted_nic1 = {
    name                          = "fronted_nic_vm_qa"
    location                      = "west us"
    resource_group_name           = "qa-rg-02"
    pip_name                      = "qa-pip-01"
    private_ip_address_allocation = "Dynamic"
    virtual_network_name          = "qa-vnet-01"
    subnets_name                  = "fronted-qa-subnet-01"
  }
}

# Nsg = {
#   nsg1={
#   name                = "fronted_nsg_qa"
#   location            = "west us"
#   resource_group_name = "qa-rg-02"
#   }
# }