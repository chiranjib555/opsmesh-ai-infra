terraform {
  required_version = ">= 1.6.0"

  backend "azurerm" {
    resource_group_name  = "rg-opsmesh-ai-hackathon"
    storage_account_name = "stopsmeshaitfstate"
    container_name       = "tfstate"
    key                  = "opsmesh-ai-hackathon.tfstate"

    use_azuread_auth = true
    use_cli          = true
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}