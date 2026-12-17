resource "aws_bedrockagentcore_gateway" "shopsmart" {
  name        = "shopsmart-gateway"
  description = "Exposes the ShopSmart backend API to Aria as MCP tools"
  role_arn    = aws_iam_role.shopsmart_gateway.arn

  protocol_type = "MCP"
  protocol_configuration {
    mcp {
      supported_versions = ["2025-11-25", "2026-07-28"]
    }
  }
  authorizer_type = "AWS_IAM"
}

resource "aws_bedrockagentcore_gateway_target" "shopsmart_api" {
  name               = "shopsmart-api"
  description        = "ShopSmart orders API"
  gateway_identifier = aws_bedrockagentcore_gateway.shopsmart.gateway_id

  credential_provider_configuration {
    gateway_iam_role {}
  }

  target_configuration {
    mcp {
      api_gateway {
        rest_api_id = aws_api_gateway_rest_api.shopsmart.id
        stage       = aws_api_gateway_stage.this.stage_name

        api_gateway_tool_configuration {
          tool_filter {
            filter_path = "/orders"
            methods     = ["GET"]
          }

          tool_filter {
            filter_path = "/orders/{orderId}"
            methods     = ["GET"]
          }

          tool_override {
            path        = "/orders"
            method      = "GET"
            name        = "list_orders"
            description = "Returns all orders placed by the given customer ID. Use when a customer asks about their order history or wants to see all their current orders. customerId is the customer ID (e.g. C001)."
          }

          tool_override {
            path        = "/orders/{orderId}"
            method      = "GET"
            name        = "get_order"
            description = "Returns a single order by its order ID. Use when a customer asks about the status, delivery or details of a specific order. orderId is the order ID (e.g. ORD-1001)."
          }
        }
      }
    }
  }

  depends_on = [aws_iam_role_policy.shopsmart_gateway]
}
