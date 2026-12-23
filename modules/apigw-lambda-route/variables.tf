variable "rest_api_id" {
  type = string
}

variable "rest_api_execution_arn" {
  type = string
}

variable "parent_id" {
  description = "root_resource_id of the REST API for a top-level path, or resource_id of the parent route."
  type        = string
}

variable "path_part" {
  description = "Last segment of the path, e.g. orders or {orderId}."
  type        = string
}

variable "http_method" {
  type = string
}

variable "operation_name" {
  description = "Unique per REST API; also used in the Lambda permission statement_id."
  type        = string
}

variable "authorization" {
  type    = string
  default = "AWS_IAM"
}

variable "request_parameters" {
  type    = map(bool)
  default = {}
}

variable "function_name" {
  type = string
}

variable "function_invoke_arn" {
  type = string
}
