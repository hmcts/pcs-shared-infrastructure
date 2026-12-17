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
  alias                           = "private_dns"
  subscription_id                 = var.private_dns_subscription_id
  resource_provider_registrations = "none"
  features {}
}

terraform {
  backend "azurerm" {}
}
