resource "azurerm_resource_group" "jaan_rg" {
  name     = "jaan_rg"
  location = "West Europe"

  tags = {
    Owner   = "Jaan"
    DueDate = "2025-09-03"
  }
}

resource "azurerm_storage_account" "jaan_storage" {
  name                     = "jaanstorageaccount"
  resource_group_name      = azurerm_resource_group.jaan_rg.name
  location                 = azurerm_resource_group.jaan_rg.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "staging"
  }
}
