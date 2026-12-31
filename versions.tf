terraform {
  required_version = ">= 1.9"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }
}

provider "azurerm" {
  # Provider 5.x registers nothing by default, so list what the lab uses
  resource_providers_to_register = [
    "Microsoft.Network",
    "Microsoft.KeyVault",
    "Microsoft.App",
    "Microsoft.ContainerRegistry",
    "Microsoft.ManagedIdentity",
    "Microsoft.OperationalInsights",
  ]

  features {
    key_vault {
      # Lab only: lets you destroy and rebuild with the same vault name
      purge_soft_delete_on_destroy = true
    }
  }
}
