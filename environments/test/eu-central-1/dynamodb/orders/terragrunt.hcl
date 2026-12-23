include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "dynamodb" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/dynamodb.hcl"
}

inputs = {
  name = "orders"
  hash_key = "order_id"
  attributes = [
    {
      name = "order_id"
      type = "S"
    }
  ]
}