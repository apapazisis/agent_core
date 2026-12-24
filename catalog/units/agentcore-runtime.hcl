terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/agentcore/runtime"
}

locals {
  env_vars    = read_terragrunt_config(find_in_parent_folders("env.hcl"))
  region_vars = read_terragrunt_config(find_in_parent_folders("region.hcl"))

  ssm_arn_prefix = "arn:aws:ssm:${local.region_vars.locals.aws_region}:${local.env_vars.locals.aws_account_id}:parameter"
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
  ecr_repository_url  = dependency.ecr.outputs.ecr_repository_url
  ecr_repository_name = dependency.ecr.outputs.ecr_repository_name

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonBedrockFullAccess",
    "arn:aws:iam::aws:policy/BedrockAgentCoreFullAccess",
    "arn:aws:iam::aws:policy/CloudWatchLogsFullAccess",
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly",
  ]
}
