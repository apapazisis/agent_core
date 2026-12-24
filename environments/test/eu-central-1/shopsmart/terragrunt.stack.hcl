unit "dynamodb-table" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/dynamodb-table"

  path = "dynamodb-table"

  values = {
    name          = "customers"
    hash_key      = "customerId"
    hash_key_type = "S"
  }
}
