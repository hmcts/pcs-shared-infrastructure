locals {
  document_intelligence_name = "${var.product}-document-intelligence-${var.env}"
}

data "azurerm_subnet" "private_endpoints" {
  name                 = "private-endpoints"
  virtual_network_name = "cft-${var.env}-vnet"
  resource_group_name  = "cft-${var.env}-network-rg"
}

module "document_intelligence" {
  source = "git@github.com:hmcts/terraform-module-ai-services?ref=main"

  providers = {
    azurerm.private_dns = azurerm.private_dns
  }

  env         = var.env
  product     = var.product
  project     = "cft"
  component   = "document-intelligence"
  common_tags = var.common_tags

  existing_resource_group_name = azurerm_resource_group.rg.name
  location                     = var.location
  subnet_id                    = data.azurerm_subnet.private_endpoints.id
  key_vault_id                 = module.key-vault.key_vault_id
  application_insights_id      = module.application_insights.id

  create_ai_foundry             = false
  create_ml_workspace           = false
  create_content_safety_account = false
  create_storage_account        = false
  create_cognitive_account      = true

  existing_cognitive_account_name = local.document_intelligence_name
  cognitive_account_kind          = "FormRecognizer"
  cognitive_account_sku           = var.document_intelligence_sku

  cognitive_account_local_auth_enabled = false
  public_network_access_cognitive      = false
  enable_managed_network               = true
}

resource "azurerm_role_assignment" "document_intelligence_user" {
  scope                = module.document_intelligence.cognitive_account_id
  role_definition_name = "Cognitive Services User"
  principal_id         = module.key-vault.managed_identity_objectid[0]
}

output "document_intelligence_endpoint" {
  value = module.document_intelligence.cognitive_account_endpoint[0]
}
