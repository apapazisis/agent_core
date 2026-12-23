output "resource_id" {
  description = "parent_id for routes nested under this one."
  value       = aws_api_gateway_resource.this.id
}

output "resource_path" {
  value = aws_api_gateway_resource.this.path
}

output "redeployment_hash" {
  description = "Changes whenever this route changes; feeds the stage's deployment triggers."
  value = sha1(jsonencode([
    aws_api_gateway_resource.this,
    aws_api_gateway_method.this,
    aws_api_gateway_integration.this,
    aws_api_gateway_method_response.this,
  ]))
}
