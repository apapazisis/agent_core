unit "list-orders-lambda" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/lambda"

  path = "list-orders-lambda"

  values = {
    name        = "list-orders"
    source_file = "${dirname(find_in_parent_folders("root.hcl"))}/lambda/list-orders/handler.py"
    output_path = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/lambda/list-orders-lambda.zip"
  }

  autoinclude {
    dependency "dynamodb-customers-table" {
      config_path = unit.dynamodb-customers-table.path
    }

    dependency "dynamodb-products-table" {
      config_path = unit.dynamodb-products-table.path
    }

    dependency "dynamodb-orders-table" {
      config_path = unit.dynamodb-orders-table.path
    }
  }
}

unit "get-order-lambda" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/lambda"

  path = "get-order-lambda"

  values = {
    name        = "get-order-lambda"
    source_file = "${dirname(find_in_parent_folders("root.hcl"))}/lambda/get-order/handler.py"
    output_path = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/lambda/get-order-lambda.zip"
  }

  autoinclude {
    dependency "dynamodb-customers-table" {
      config_path = unit.dynamodb-customers-table.path
    }

    dependency "dynamodb-products-table" {
      config_path = unit.dynamodb-products-table.path
    }

    dependency "dynamodb-orders-table" {
      config_path = unit.dynamodb-orders-table.path
    }
  }
}