resource "aws_bedrockagentcore_gateway" "shopsmart" {
  name        = "shopsmart-gateway"
  description = "Exposes the ShopSmart backend API to Aria as MCP tools"
  role_arn    = aws_iam_role.shopsmart_gateway.arn

  protocol_type   = "MCP"
  authorizer_type = "AWS_IAM"
}
