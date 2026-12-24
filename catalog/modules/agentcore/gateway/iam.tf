resource "aws_iam_role" "this" {
  name               = "${var.name}-role"
  assume_role_policy = data.aws_iam_policy_document.trust.json
}

resource "aws_iam_role_policy" "api_invoke" {
  count = length(var.api_gateway_targets) > 0 ? 1 : 0

  name   = "ApiGatewayInvoke"
  role   = aws_iam_role.this.id
  policy = data.aws_iam_policy_document.api_invoke[0].json
}
