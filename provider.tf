terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.9.0"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "azurerm" {
  alias                           = "aks"
  subscription_id                 = var.aks_subscription_id
  resource_provider_registrations = "none"
  features {}
}

provider "azurerm" {
  alias                           = "aks_preview"
  subscription_id                 = var.env == "aat" ? var.preview_subscription_id : var.aks_subscription_id
  resource_provider_registrations = "none"
  features {}
}

terraform {
  backend "azurerm" {}
}
