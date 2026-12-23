include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "dynamodb" {
  path = "${dirname(find_in_parent_folders("root.hcl"))}/_envcommon/dynamodb.hcl"
}

inputs = {
  name = "products"
  hash_key = "product_id"
  attributes = [
    {
      name = "product_id"
      type = "S"
    }
  ]
}