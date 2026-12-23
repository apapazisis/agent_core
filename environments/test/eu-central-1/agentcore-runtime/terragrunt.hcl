include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "agentcore-runtime" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/agentcore-runtime.hcl"
}