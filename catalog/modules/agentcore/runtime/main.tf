resource "aws_bedrockagentcore_agent_runtime" "aria" {
  agent_runtime_name = "aria"
  description        = "Module 03 — Runtime"
  role_arn           = aws_iam_role.aria.arn

  agent_runtime_artifact {
    container_configuration {
      container_uri = "${var.ecr_repository_url}@${"sha256:6ecb13a11019882058a0585c0681e31c6b56cb0ea0e1c3bb016b970637a5f920"}"
    }
  }

  network_configuration {
    network_mode = "PUBLIC"
  }

  environment_variables = {
    AWS_REGION = data.aws_region.current.region
  }

  depends_on = [aws_iam_service_linked_role.agentcore_runtime_identity]
}

resource "aws_cloudwatch_log_group" "aria_runtime" {
  name              = "/aws/bedrock-agentcore/runtimes/${aws_bedrockagentcore_agent_runtime.aria.agent_runtime_id}-DEFAULT"
  retention_in_days = 14
}