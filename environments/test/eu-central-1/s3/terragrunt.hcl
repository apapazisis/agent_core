include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "s3" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/s3.hcl"
}