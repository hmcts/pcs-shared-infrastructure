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