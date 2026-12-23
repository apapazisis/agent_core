terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/agentcore/gateway"
}

dependency "apigw-rest-api" {
  config_path = "${get_terragrunt_dir()}/../apigw-rest-api"

  mock_outputs = {
    rest_api_id = "mock0000"
    stage_name  = "mock"
  }
  mock_outputs_allowed_terraform_commands = ["init", "validate", "plan"]
}

inputs = {
  name        = "shopsmart-gateway"
  description = "Exposes the ShopSmart backend API to Aria as MCP tools"

  api_gateway_targets = {
    "shopsmart-api" = {
      description = "ShopSmart orders API"
      rest_api_id = dependency.apigw-rest-api.outputs.rest_api_id
      stage       = dependency.apigw-rest-api.outputs.stage_name

      tools = {
        list_orders = {
          path        = "/orders"
          method      = "GET"
          description = "Returns all orders placed by the given customer ID. Use when a customer asks about their order history or wants to see all their current orders. customerId is the customer ID (e.g. C001)."
        }
        get_order = {
          path        = "/orders/{orderId}"
          method      = "GET"
          description = "Returns a single order by its order ID. Use when a customer asks about the status, delivery or details of a specific order. orderId is the order ID (e.g. ORD-1001)."
        }
      }
    }
  }
}
