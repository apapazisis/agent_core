include "root" {
  path = find_in_parent_folders("root.hcl")
  expose = true
}

include "s3" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/s3.hcl"
  expose = true
}

inputs = {
  name = "${include.s3.inputs.name}-${include.root.locals.account_id}"
}