unit "s3-knowledge-base" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/s3-bucket"

  path = "s3-knowledge-base"

  values = {
    name          = "knowledge-base"
    force_destroy = true
  }
}