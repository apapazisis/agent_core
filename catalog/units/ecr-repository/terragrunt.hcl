include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/modules/ecr-repository"
}

inputs = {
  name                 = values.name
  image_tag_mutability = values.image_tag_mutability
  force_delete         = values.force_delete
  scan_on_push         = values.scan_on_push
}