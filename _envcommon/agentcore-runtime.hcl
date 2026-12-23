terraform {
    source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/agentcore/runtime"
}

dependency "ecr" {
  config_path = "${get_terragrunt_dir()}/../ecr"

  mock_outputs = {
    ecr_repository_url  = "000000000000.dkr.ecr.eu-central-1.amazonaws.com/mock"
    ecr_image_digest    = "sha256:0000000000000000000000000000000000000000000000000000000000000000"
    ecr_repository_name = "mock"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
    ecr_repository_url = dependency.ecr.outputs.ecr_repository_url
    ecr_repository_name = dependency.ecr.outputs.ecr_repository_name
}