output "rest_api_id" {
  value = aws_api_gateway_rest_api.this.id
}

output "root_resource_id" {
  description = "Parent of the top-level routes, e.g. /orders."
  value       = aws_api_gateway_rest_api.this.root_resource_id
}

output "execution_arn" {
  description = "Used as the source_arn prefix of the Lambda permissions."
  value       = aws_api_gateway_rest_api.this.execution_arn
}
