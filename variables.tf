variable "product" {}

variable "location" {
  default = "UK South"
}

variable "env" {}

variable "jenkins_AAD_objectId" {}

variable "common_tags" {
  type = map(string)
}

variable "product_group_name" {
  default = "DTS Possession Claim Service"
}

variable "family" {
  default     = "C"
  description = "The SKU family/pricing group to use. Valid values are `C` (for Basic/Standard SKU family) and `P` (for Premium). Use P for higher availability, but beware it costs a lot more."
}

variable "sku_name" {
  default     = "Basic"
  description = "The SKU of Redis to use. Possible values are `Basic`, `Standard` and `Premium`."
}

variable "capacity" {
  default     = "1"
  description = "The size of the Redis cache to deploy. Valid values are 1, 2, 3, 4, 5"
}

variable "hmc_service_id" {
  default     = "AAA3"
  description = "Service Id used to filter the messages to subscription"
}

variable "sampling_percentage" {
  default     = null
  description = "Specifies the sampling percentage for Application Insights"
  type        = number
}

variable "sdp_readers" {
  type        = map(string)
  default     = {}
  description = "SDP identities that read the sdp-export container, as name => object ID."
}

variable "managed_redis_sku_name" {
  default     = "Balanced_B1"
  description = "The Azure Managed Redis SKU, in <Tier>_<Size> form. Tiers are Balanced (B), ComputeOptimized (X), FlashOptimized (A) and MemoryOptimized (M)."
}

variable "private_dns_subscription_id" {
  default     = "1baf5470-1c3e-40d3-a6f7-74bfbce4b348"
  description = "Subscription holding the core-infra private DNS zones."
}

variable "document_intelligence_sku" {
  default     = "S0"
  description = "SKU of the Document Intelligence account. F0 is limited to 500 pages a month and two pages per document."
}

variable "aks_subscription_id" {
  description = "Subscription holding the CFT AKS network. Injected by the CNP pipeline."
}

variable "preview_subscription_id" {
  default     = "8b6ea922-0862-443e-af15-6056e1c9b9a4"
  description = "Subscription holding the preview AKS network, used in aat only."
}
