locals {
  # tool_filter wants one block per path with all its methods,
  # so group the tools of each target by path.
  api_gateway_filters = {
    for target_name, target in var.api_gateway_targets : target_name => {
      for tool in values(target.tools) : tool.path => tool.method...
    }
  }
}

resource "aws_bedrockagentcore_gateway" "this" {
  name        = var.name
  description = var.description
  role_arn    = aws_iam_role.this.arn

  protocol_type = "MCP"
  protocol_configuration {
    mcp {
      supported_versions = var.protocol_versions
    }
  }

  authorizer_type = var.authorizer_type

  dynamic "authorizer_configuration" {
    for_each = var.authorizer_type == "CUSTOM_JWT" ? [var.jwt_authorizer] : []
    content {
      custom_jwt_authorizer {
        discovery_url    = authorizer_configuration.value.discovery_url
        allowed_audience = authorizer_configuration.value.allowed_audience
        allowed_clients  = authorizer_configuration.value.allowed_clients
      }
    }
  }
}

resource "aws_bedrockagentcore_gateway_target" "api_gateway" {
  for_each = var.api_gateway_targets

  name               = each.key
  description        = each.value.description
  gateway_identifier = aws_bedrockagentcore_gateway.this.gateway_id

  credential_provider_configuration {
    gateway_iam_role {}
  }

  target_configuration {
    mcp {
      api_gateway {
        rest_api_id = each.value.rest_api_id
        stage       = each.value.stage

        api_gateway_tool_configuration {
          dynamic "tool_filter" {
            for_each = local.api_gateway_filters[each.key]
            content {
              filter_path = tool_filter.key
              methods     = distinct(tool_filter.value)
            }
          }

          dynamic "tool_override" {
            for_each = each.value.tools
            content {
              name        = tool_override.key
              path        = tool_override.value.path
              method      = tool_override.value.method
              description = tool_override.value.description
            }
          }
        }
      }
    }
  }

  depends_on = [aws_iam_role_policy.api_invoke]
}
