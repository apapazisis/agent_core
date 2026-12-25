unit "apigw-rest-api" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-rest-api"

  path = "apigw-rest-api"

  values = {
    name = "agent-core"
  }
}

unit "list-orders-route" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-route"

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path

      mock_outputs = {
        rest_api_id = ""
      }
    }
  }
}

unit "get-order-route" {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/units/apigw-route"

  autoinclude {
    dependency "apigw-rest-api" {
      config_path = unit.apigw-rest-api.path

      mock_outputs = {
        rest_api_id = ""
      }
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

