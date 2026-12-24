include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/modules/dynamodb-table"
}

inputs = {
  name          = values.name
  hash_key      = values.hash_key
  hash_key_type = values.hash_key_type

  billing_mode  = try(values.billing_mode, "PAY_PER_REQUEST")
}