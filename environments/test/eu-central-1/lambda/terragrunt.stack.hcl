unit "list-orders-lambda" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/lambda"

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