variable "ecr_repository_url" {
  type = string
}

variable "ecr_repository_name" {
  type = string
}

variable "managed_policy_arns" {
  description = "AWS managed (or customer managed) policies attached to the runtime role."
  type        = list(string)
  default     = []
}

variable "inline_policies" {
  description = "Inline policies of the runtime role, keyed by policy name."
  type = map(list(object({
    sid       = optional(string)
    effect    = optional(string, "Allow")
    actions   = list(string)
    resources = list(string)
  })))
  default = {}
}
