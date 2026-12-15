resource "aws_ssm_parameter" "aria_region" {
  name  = "/aria/region"
  type  = "String"
  value = data.aws_region.current.region
}

resource "aws_ssm_parameter" "aria_model_id" {
  name  = "/aria/model_id"
  type  = "String"
  value = "eu.anthropic.claude-sonnet-4-6"
}

resource "aws_ssm_parameter" "aria_runtime_arn" {
  name  = "/aria/runtime_arn"
  type  = "String"
  value = aws_bedrockagentcore_agent_runtime.aria.agent_runtime_arn
}