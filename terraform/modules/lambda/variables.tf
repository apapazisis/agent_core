variable "name" {
  type = string
}

variable "filename" {
  type    = string
}

variable "source_code_hash" {
  type    = string
}

variable "environment_variables" {
  type    = map(string)
  default = {}
}

variable "policy_statements" {
  type = list(object({
    actions   = list(string)
    resources = list(string)
  }))
  default = []
}