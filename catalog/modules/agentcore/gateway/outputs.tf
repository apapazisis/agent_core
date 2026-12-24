output "gateway_id" {
  value = aws_bedrockagentcore_gateway.this.gateway_id
}

output "gateway_arn" {
  value = aws_bedrockagentcore_gateway.this.gateway_arn
}

output "gateway_url" {
  value = aws_bedrockagentcore_gateway.this.gateway_url
}

output "role_arn" {
  value = aws_iam_role.this.arn
}

output "api_gateway_target_ids" {
  value = { for name, target in aws_bedrockagentcore_gateway_target.api_gateway : name => target.target_id }
}
