unit "apigw-rest-api" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-rest-api"

  path = "apigw-rest-api"

  values = {
    name = "agent-core"
  }
}

unit "list-orders-route" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-route"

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
    }

    dependency "list-orders-lambda" {
      config_path = unit.list-orders-lambda.path
    }

    input = {
      rest_api_id         = dependency.apigw-rest-api.outputs.rest_api_id
      execution_arn       = dependency.apigw-rest-api.outputs.execution_arn
      parent_id           = dependency.apigw-rest-api.outputs.root_resource_id
      function_name       = dependency.list-orders-lambda.outputs.function_name
      function_invoke_arn = dependency.list-orders-lambda.outputs.function_invoke_arn
    }
  }
}

unit "get-order-route" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-route"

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
    }

    dependency "get-order-lambda" {
      config_path = unit.get-order-lambda.path
    }

    dependency "list-orders-route" {
      config_path = unit.list-orders-route.path
    }

    inputs = {
      parent_id           = dependency.parent.outputs.resource_id
      rest_api_id         = dependency.apigw-rest-api.outputs.rest_api_id
      execution_arn       = dependency.apigw-rest-api.outputs.execution_arn
      parent_id           = dependency.list-orders-lambda.outputs.resource_id
      function_name       = dependency.get-order-lambda.outputs.function_name
      function_invoke_arn = dependency.get-order-lambda.outputs.function_invoke_arn
    }
  }
}

unit "apigw-stage" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-stage"

  path = "apigw-stage"

  values = {
    name = "agent-core"
  }

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path
    }

    dependency "list-orders-route" {
      config_path = unit.list-orders-route.path
    }

    dependency "get-order-route" {
      config_path = unit.get-order-route.path
    }
  }
}

