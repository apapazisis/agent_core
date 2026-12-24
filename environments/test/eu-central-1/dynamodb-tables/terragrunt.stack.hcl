unit "dynamodb-customers-table" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/dynamodb-table"

  path = "dynamodb-customers-table"

  values = {
    name          = "customers"
    hash_key      = "customerId"
    hash_key_type = "S"
  }
}

unit "dynamodb-products-table" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/dynamodb-table"

  path = "dynamodb-products-table"

  values = {
    name          = "products"
    hash_key      = "productId"
    hash_key_type = "S"
  }
}

unit "dynamodb-orders-table" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/dynamodb-table"

  path = "dynamodb-orders-table"

  values = {
    name          = "orders"
    hash_key      = "orderId"
    hash_key_type = "S"
  }
}
