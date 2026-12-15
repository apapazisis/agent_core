variable "agent_name" {
  description = "Μόνο [a-zA-Z][a-zA-Z0-9_]{0,47}: όχι παύλες"
  type        = string
  default     = "my_agent"
}

variable "image_tag" {
  description = "Immutable tag (π.χ. git SHA) του ARM64 image στο ECR"
  type        = string
}

variable "environment" {
  description = "Όνομα του runtime endpoint (π.χ. dev, staging, prod)"
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9_]{0,47}$", var.environment))
    error_message = "Το environment πρέπει να ταιριάζει με [a-zA-Z][a-zA-Z0-9_]{0,47} (όχι παύλες)."
  }
}