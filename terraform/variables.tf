variable "subscription_id" {
  description = "Azure subscription ID used for the OpsMesh AI hackathon environment."
  type        = string
  sensitive   = true
}

variable "location" {
  description = "Default Azure region for OpsMesh AI hackathon resources."
  type        = string
  default     = "East US 2"
}

variable "resource_group_name" {
  description = "Resource group for the OpsMesh AI hackathon environment."
  type        = string
  default     = "rg-opsmesh-ai-hackathon"
}
