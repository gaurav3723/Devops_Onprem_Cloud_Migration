terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "tfstate${var.environment}"
    container_name       = "tfstate"
    key                  = "petclinic-${var.environment}.tfstate"
  }
}
