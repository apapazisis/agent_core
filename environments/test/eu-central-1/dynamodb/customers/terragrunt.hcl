include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "dynamodb" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/dynamodb.hcl"
}

inputs = {
  name = "customers"
  hash_key = "customer_id"
  attributes = [
    {
      name = "customer_id"
      type = "S"
    }
  ]
}