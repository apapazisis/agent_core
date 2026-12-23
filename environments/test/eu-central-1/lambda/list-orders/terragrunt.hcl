include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "lambda" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/lambda.hcl"
}

dependency "orders_table" {
  config_path = "${get_terragrunt_dir()}/../../dynamodb/orders"

  mock_outputs = {
    table_name = "orders"
    table_arn  = "arn:aws:dynamodb:eu-central-1:000000000000:table/orders"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
  name = "list_orders"

  # Absolute paths: Terragrunt runs the module from .terragrunt-cache.
  source_file = "${get_repo_root()}/lambda/list_orders/handler.py"
  output_path = "${get_terragrunt_dir()}/.terragrunt-cache/list_orders.zip"

  environment_variables = {
    ORDERS_TABLE = dependency.orders_table.outputs.table_name
  }

  policy_statements = [
    {
      actions   = ["dynamodb:Query", "dynamodb:Scan"]
      resources = [dependency.orders_table.outputs.table_arn]
    }
  ]
}
