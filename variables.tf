variable "name" {
  description = "(Required) The name of VPC Network."
  type        = string
}

variable "description" {
  description = "(Optional) The description of VPC Network."
  type        = string
  default     = null
}

variable "cidr" {
  description = "(Optional) CIDR Block: IPv4 or IPv6 CIDR."
  type        = string
  default     = null
}

variable "is_default" {
  description = "(Optional) Determines the VPC Network is default network. Deafult is FALSE."
  type        = bool
  default     = false
}

variable "create" {
  description = "(Optional) Determines whether resources will be created (affects all resources). Default is TRUE."
  type        = bool
  default     = true
}

variable "create_igw" {
  description = "(Optional) Determines whether the internet gateway will be created. Default is FALSE."
  type        = bool
  default     = false
}

# variable "tags" {
#   type = map(string)
#   description = "(Optional) The tag of VPC Network."
#   default = {}
# }
