include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "agentcore-runtime" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/agentcore-runtime.hcl"
  merge_strategy = "deep"
}

dependency "agentcore-gateway" {
  config_path = "${get_terragrunt_dir()}/../agentcore-gateway"

  mock_outputs = {
    gateway_arn = "arn:aws:bedrock-agentcore:eu-central-1:000000000000:gateway/mock"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
  inline_policies = {
    AriaGatewayInvoke = [
      {
        sid       = "InvokeGateways"
        actions   = ["bedrock-agentcore:InvokeGateway"]
        resources = [dependency.agentcore-gateway.outputs.gateway_arn]
      }
    ]
  }
}
