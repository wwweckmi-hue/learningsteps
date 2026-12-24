terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-ls-rg"
    storage_account_name = "tfstatelsevo1224"
    container_name       = "tfstate"
    key                  = "learningsteps-evolution.tfstate"
    subscription_id      = "d5249aea-c22b-4c94-bbd7-3bd22b77bda9"
  }
}
