variable "name" {
  description = "Gateway name. Also used as the prefix of the IAM role name."
  type        = string
}

variable "description" {
  type    = string
  default = null
}

variable "protocol_versions" {
  description = "MCP protocol versions the gateway supports."
  type        = list(string)
  default     = ["2025-11-25", "2026-07-28"]
}

variable "authorizer_type" {
  description = "How inbound callers are authenticated: AWS_IAM or CUSTOM_JWT."
  type        = string
  default     = "AWS_IAM"

  validation {
    condition     = contains(["AWS_IAM", "CUSTOM_JWT"], var.authorizer_type)
    error_message = "authorizer_type must be AWS_IAM or CUSTOM_JWT."
  }
}

variable "jwt_authorizer" {
  description = "Required when authorizer_type is CUSTOM_JWT."
  type = object({
    discovery_url    = string
    allowed_audience = optional(list(string))
    allowed_clients  = optional(list(string))
  })
  default = null

  validation {
    condition     = var.authorizer_type != "CUSTOM_JWT" || var.jwt_authorizer != null
    error_message = "jwt_authorizer is required when authorizer_type is CUSTOM_JWT."
  }
}

variable "api_gateway_targets" {
  description = <<-EOT
    API Gateway REST APIs exposed as MCP tools, keyed by target name.
    Each entry in tools is keyed by the tool name the agent sees.
  EOT
  type = map(object({
    description = optional(string)
    rest_api_id = string
    stage       = string
    tools = map(object({
      path        = string
      method      = string
      description = string
    }))
  }))
  default = {}
}
