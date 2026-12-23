variable "name" {
  type = string
}

variable "description" {
  type    = string
  default = null
}

variable "endpoint_types" {
  description = "REGIONAL, EDGE or PRIVATE."
  type        = list(string)
  default     = ["REGIONAL"]
}
