variable "name" {
  type = string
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

variable "source_file" {
  type    = string
}

variable "output_path" {
  type    = string
}