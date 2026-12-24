variable "name" {
  type        = string
  description = "The name of the ECR repository."
}

variable "image_tag_mutability" {
  type        = string
  description = "The tag mutability setting for the repository. Valid values are MUTABLE or IMMUTABLE."
  default     = "MUTABLE"
}

variable "force_delete" {
  type        = bool
  description = "If true, force deletion of the repository even if it contains images."
  default     = false
}

variable "scan_on_push" {
  type        = bool
  description = "If true, enables image scanning on push."
  default     = true
}