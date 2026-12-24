resource "aws_iam_service_linked_role" "agentcore_runtime_identity" {
  aws_service_name = "runtime-identity.bedrock-agentcore.amazonaws.com"
}

resource "aws_iam_role" "aria" {
  name               = "AriaAgentExecutionRole"
  assume_role_policy = data.aws_iam_policy_document.aria_trust.json
}

resource "aws_iam_role_policy_attachment" "aria" {
  for_each = toset(var.managed_policy_arns)

  role       = aws_iam_role.aria.name
  policy_arn = each.value
}

data "aws_iam_policy_document" "inline" {
  for_each = var.inline_policies

  dynamic "statement" {
    for_each = each.value
    content {
      sid       = statement.value.sid
      effect    = statement.value.effect
      actions   = statement.value.actions
      resources = statement.value.resources
    }
  }
}

resource "aws_iam_role_policy" "inline" {
  for_each = var.inline_policies

  name   = each.key
  role   = aws_iam_role.aria.id
  policy = data.aws_iam_policy_document.inline[each.key].json
}
