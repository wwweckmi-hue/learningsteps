# DEMO (nur zur Veranschaulichung des IaC-Gates):
# Eine absichtlich unsichere Regel - SSH aus dem gesamten Internet offen.
# Das Gate (checkov) MUSS diesen Push blockieren.
resource "azurerm_network_security_group" "demo_bad" {
  name                = "demo-bad-nsg"
  location            = data.azurerm_resource_group.main.location
  resource_group_name = data.azurerm_resource_group.main.name

  security_rule {
    name                       = "AllowSSHFromAnywhere"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
