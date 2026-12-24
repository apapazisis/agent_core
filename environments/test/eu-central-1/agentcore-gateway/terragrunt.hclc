include "root" {
  path = find_in_parent_folders("root.hcl")
  expose = true
}

include "agentcore-gateway" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/agentcore-gateway.hcl"
  merge_strategy = "deep"
}

inputs = {
  api_gateway_targets = {
    "shopsmart-api" = {
      stage       = include.root.locals.stage_name
    }
  }
}