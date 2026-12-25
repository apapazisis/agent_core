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

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path

      mock_outputs = {
        rest_api_id = ""
      }
    }

    dependency "list-orders-lambda" {
      config_path = unit.list-orders-lambda.path
    }
  }
}

unit "get-order-route" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-route"

  path = "get-order-route"

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path

      mock_outputs = {
        rest_api_id = ""
      }
    }

    dependency "get-order-lambda" {
      config_path = unit.get-order-lambda.path
    }

    dependency "list-orders-route" {
      config_path = unit.list-orders-route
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

      mock_outputs = {
        arn = ""
      }
    }

    dependency "list-orders-route" {
      config_path = unit.list-orders-route.path

      mock_outputs = {
        arn = ""
      }
    }

    dependency "get-order-route" {
      config_path = unit.get-order-route.path

      mock_outputs = {
        arn = ""
      }
    }
  }
}

