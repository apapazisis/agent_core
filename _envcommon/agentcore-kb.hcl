terraform {
    source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/agentcore/knowledge-base"
}

dependency "s3" {
  config_path = "${get_terragrunt_dir()}/../s3"

  mock_outputs = {
    bucket_name = "mock0000"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
    bucket_name = dependency.s3.outputs.bucket_name
}