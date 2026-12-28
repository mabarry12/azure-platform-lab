variable "location" {
  type    = string
  default = "eastus2"
}

variable "suffix" {
  type        = string
  description = "Makes globally unique names, 3 to 8 lowercase letters or digits"

  validation {
    condition     = can(regex("^[a-z0-9]{3,8}$", var.suffix))
    error_message = "Use 3 to 8 lowercase letters or digits."
  }
}
variable "admin_object_id" {
  type        = string
  description = "Object ID of the user who manages secrets in the vault"
}


