unit "ecr-repository" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/ecr-repository"

  path = "ecr-repository"

  values = {
    name                 = "aria-agent"
    image_tag_mutability = "MUTABLE"
    force_delete         = true
    scan_on_push         = false
  }
}