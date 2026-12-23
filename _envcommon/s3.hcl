terraform {
    source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/s3"
}

inputs = {
  name = "shopsmart-knowledge-base"
}