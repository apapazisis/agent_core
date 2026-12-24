include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/modules/s3-bucket"
}

inputs = {
  name          = values.name
  force_destroy = values.force_destroy
}