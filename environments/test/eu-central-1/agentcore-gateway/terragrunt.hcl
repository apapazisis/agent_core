include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "agentcore-gateway" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/agentcore-gateway.hcl"
}
