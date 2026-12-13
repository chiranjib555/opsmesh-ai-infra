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

variable "tfstate_storage_account_name" {
  description = "Globally unique Azure Storage Account name for OpsMesh AI Terraform state."
  type        = string

  validation {
    condition = (
      length(var.tfstate_storage_account_name) >= 3 &&
      length(var.tfstate_storage_account_name) <= 24 &&
      can(regex("^[a-z0-9]+$", var.tfstate_storage_account_name))
    )

    error_message = "Storage account name must contain 3-24 lowercase letters and numbers only."
  }
}

variable "terraform_operator_object_id" {
  description = "Microsoft Entra Object ID of the Terraform operator."
  type        = string
}