unit "s3-knowledge-base" {
  source = "github.com/apapazisis/terragrunt-catalog//units/s3-bucket"

  path = "s3-knowledge-base"

  values = {
    name          = "knowledge-base"
    force_destroy = true
  }
}

unit "ecr-repository" {
  source = "github.com/apapazisis/terragrunt-catalog//units/ecr-repository"

  path = "ecr-repository"

  values = {
    name                 = "aria-agent"
    image_tag_mutability = "MUTABLE"
    force_delete         = true
    scan_on_push         = false
  }
}

unit "dynamodb-customers-table" {
  source = "github.com/apapazisis/terragrunt-catalog//units/dynamodb-table"

  path = "dynamodb-customers-table"

  values = {
    name          = "customers"
    hash_key      = "customerId"
    hash_key_type = "S"
  }
}

unit "dynamodb-products-table" {
  source = "github.com/apapazisis/terragrunt-catalog//units/dynamodb-table"

  path = "dynamodb-products-table"

  values = {
    name          = "products"
    hash_key      = "productId"
    hash_key_type = "S"
  }
}

unit "dynamodb-orders-table" {
  source = "github.com/apapazisis/terragrunt-catalog//units/dynamodb-table"

  path = "dynamodb-orders-table"

  values = {
    name          = "orders"
    hash_key      = "orderId"
    hash_key_type = "S"
  }
}

unit "list-orders-lambda" {
  source = "github.com/apapazisis/terragrunt-catalog//units/lambda"

  path = "list-orders-lambda"

  values = {
    name        = "list-orders"
    source_file = "${dirname(find_in_parent_folders("root.hcl"))}/lambda/list-orders/handler.py"
    output_path = "${get_terragrunt_dir()}/.terragrunt-stack/list-orders-lambda/list-orders-lambda.zip"
  }

  autoinclude {
    dependency "dynamodb-customers-table" {
      config_path = unit.dynamodb-customers-table.path

      mock_outputs = {
        name          = "customers"
        hash_key      = "customerId"
        hash_key_type = "S"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "dynamodb-products-table" {
      config_path = unit.dynamodb-products-table.path

      mock_outputs = {
        name          = "products"
        hash_key      = "productId"
        hash_key_type = "S"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "dynamodb-orders-table" {
      config_path = unit.dynamodb-orders-table.path

      mock_outputs = {
        name          = "orders"
        hash_key      = "orderId"
        hash_key_type = "S"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }
  }
}

unit "get-order-lambda" {
  source = "github.com/apapazisis/terragrunt-catalog//units/lambda"

  path = "get-order-lambda"

  values = {
    name        = "get-order-lambda"
    source_file = "${dirname(find_in_parent_folders("root.hcl"))}/lambda/get-order/handler.py"
    output_path = "${get_terragrunt_dir()}/.terragrunt-stack/get-order-lambda/get-order-lambda.zip"
  }

  autoinclude {
    dependency "dynamodb-customers-table" {
      config_path = unit.dynamodb-customers-table.path

      mock_outputs = {
        name          = "customers"
        hash_key      = "customerId"
        hash_key_type = "S"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "dynamodb-products-table" {
      config_path = unit.dynamodb-products-table.path

      mock_outputs = {
        name          = "products"
        hash_key      = "productId"
        hash_key_type = "S"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "dynamodb-orders-table" {
      config_path = unit.dynamodb-orders-table.path

      mock_outputs = {
        name          = "orders"
        hash_key      = "orderId"
        hash_key_type = "S"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }
  }
}

unit "apigw-rest-api" {
  source = "github.com/apapazisis/terragrunt-catalog//units/apigw-rest-api"

  path = "apigw-rest-api"

  values = {
    name = "agent-core"
  }
}

unit "list-orders-route" {
  source = "github.com/apapazisis/terragrunt-catalog//units/apigw-route"

  path = "list-orders-route"

  values = {
    path_part      = "orders"
    http_method    = "GET"
    operation_name = "list_orders"
    # request_parameters = {
    #   "method.request.querystring.customerId" = true
    # }
  }

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path

      mock_outputs = {
        rest_api_id      = "rest-api-id"
        root_resource_id = "resource-id"
        execution_arn    = "execution-arn"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "list-orders-lambda" {
      config_path = unit.list-orders-lambda.path

      mock_outputs = {
        function_name       = "function-name"
        function_invoke_arn = "function-arn"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    inputs = {
      rest_api_id            = dependency.apigw-rest-api.outputs.rest_api_id
      rest_api_execution_arn = dependency.apigw-rest-api.outputs.execution_arn
      parent_id              = dependency.apigw-rest-api.outputs.root_resource_id
      function_name          = dependency.list-orders-lambda.outputs.function_name
      function_invoke_arn    = dependency.list-orders-lambda.outputs.function_invoke_arn
    }
  }
}

unit "get-order-route" {
  source = "github.com/apapazisis/terragrunt-catalog//units/apigw-route"

  path = "get-order-route"

  values = {
    path_part      = "{orderId}"
    http_method    = "GET"
    operation_name = "get_order"
    # request_parameters = {
    #   "method.request.path.orderId" = true
    # }
  }

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path

      mock_outputs = {
        rest_api_id      = "rest-api-id"
        root_resource_id = "resource-id"
        execution_arn    = "execution-arn"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "get-order-lambda" {
      config_path = unit.get-order-lambda.path

      mock_outputs = {
        function_name       = "function-name"
        function_invoke_arn = "function-arn"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "list-orders-route" {
      config_path = unit.list-orders-route.path

      mock_outputs = {
        resource_id       = "resource-id"
        resource_path     = "resource-path"
        redeployment_hash = "redeployment-hash"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    inputs = {
      rest_api_id            = dependency.apigw-rest-api.outputs.rest_api_id
      rest_api_execution_arn = dependency.apigw-rest-api.outputs.execution_arn
      parent_id              = dependency.list-orders-route.outputs.resource_id
      function_name          = dependency.get-order-lambda.outputs.function_name
      function_invoke_arn    = dependency.get-order-lambda.outputs.function_invoke_arn
    }
  }
}

unit "apigw-stage" {
  source = "github.com/apapazisis/terragrunt-catalog//units/apigw-stage"

  path = "apigw-stage"

  values = {
    stage_name = "agent-core"
  }

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path

      mock_outputs = {
        rest_api_id      = "rest-api-id"
        root_resource_id = "resource-id"
        execution_arn    = "execution-arn"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "list-orders-route" {
      config_path = unit.list-orders-route.path

      mock_outputs = {
        resource_id       = "resource-id"
        resource_path     = "resource-path"
        redeployment_hash = "redeployment-hash"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    dependency "get-order-route" {
      config_path = unit.get-order-route.path

      mock_outputs = {
        resource_id       = "resource-id"
        resource_path     = "resource-path"
        redeployment_hash = "redeployment-hash"
      }

      mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
    }

    inputs = {
      rest_api_id = dependency.apigw-rest-api.outputs.rest_api_id
      redeployment_hashes = [
        dependency.list-orders-route.outputs.redeployment_hash,
        dependency.get-order-route.outputs.redeployment_hash
      ]
    }
  }
}

