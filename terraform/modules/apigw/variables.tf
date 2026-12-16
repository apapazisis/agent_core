variable "rest_api_id" {
  type = string
}

variable "rest_api_root_resource_id" {
  type = string
}

variable "rest_api_execution_arn" {
  type = string
}

variable "function_name" {
  type = string
}

variable "function_invoke_arn" {
  type = string
}

variable "http_method" {
  type = string
}

variable "operation_name" {
  type = string
}

variable "request_parameters" {
  type    = map(bool)
  default = {}
}

variable "request_models" {
  type    = map(string)
  default = {}
}

variable "path_part" {
  type = string
}