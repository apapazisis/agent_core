# locals {
#   okta_discovery_url = "https://trial-3061449.okta.com/.well-known/oauth-authorization-server/oauth2/aus1b2hamepvayh93698"
#   okta_audience      = "api://mcp-gateway"
#   okta_client_id     = "0o"
#   github_pat         = "ghp_"
# }

# resource "aws_bedrockagentcore_gateway" "github" {
#   name        = "github-gateway"
#   description = "Exposes the GitHub MCP server to Okta-authenticated clients"
#   role_arn    = aws_iam_role.github_gateway.arn

#   protocol_type = "MCP"
#   protocol_configuration {
#     mcp {
#       supported_versions = ["2025-11-25", "2026-07-28"]
#     }
#   }

#   policy_engine_configuration {
#     arn  = aws_bedrockagentcore_policy_engine.github.policy_engine_arn
#     mode = "ENFORCE"
#   }

#   authorizer_type = "CUSTOM_JWT"
#   authorizer_configuration {
#     custom_jwt_authorizer {
#       discovery_url    = local.okta_discovery_url
#       allowed_audience = [local.okta_audience]

#       # Okta puts the client ID in "cid"; allowed_clients only checks "client_id".
#       custom_claim {
#         inbound_token_claim_name       = "cid"
#         inbound_token_claim_value_type = "STRING"

#         authorizing_claim_match_value {
#           claim_match_operator = "EQUALS"

#           claim_match_value {
#             match_value_string = local.okta_client_id
#           }
#         }
#       }
#     }
#   }

#   # The role must be able to use the policy engine before it is attached.
#   depends_on = [aws_iam_role_policy.github_gateway_policy_engine]
# }

# resource "aws_bedrockagentcore_api_key_credential_provider" "github" {
#   name               = "github-pat"
#   api_key_wo         = local.github_pat
#   api_key_wo_version = 1 # Bump to push a rotated PAT
# }

# resource "aws_bedrockagentcore_gateway_target" "github" {
#   name               = "github"
#   description        = "GitHub remote MCP server"
#   gateway_identifier = aws_bedrockagentcore_gateway.github.gateway_id

#   credential_provider_configuration {
#     api_key {
#       provider_arn              = aws_bedrockagentcore_api_key_credential_provider.github.credential_provider_arn
#       credential_location       = "HEADER"
#       credential_parameter_name = "Authorization"
#       credential_prefix         = "Bearer"
#     }
#   }

#   target_configuration {
#     mcp {
#       mcp_server {
#         endpoint = "https://api.githubcopilot.com/mcp/"
#       }
#     }
#   }

#   depends_on = [aws_iam_role_policy.github_gateway]
# }

# resource "aws_iam_role" "github_gateway" {
#   name               = "GitHubGatewayRole"
#   assume_role_policy = data.aws_iam_policy_document.shopsmart_gateway_trust.json
# }

# data "aws_iam_policy_document" "github_gateway" {
#   statement {
#     sid     = "GetWorkloadAccessToken"
#     effect  = "Allow"
#     actions = ["bedrock-agentcore:GetWorkloadAccessToken"]
#     resources = [
#       "arn:aws:bedrock-agentcore:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:workload-identity-directory/default",
#       aws_bedrockagentcore_gateway.github.workload_identity_details[0].workload_identity_arn,
#     ]
#   }

#   statement {
#     sid     = "GetGitHubPat"
#     effect  = "Allow"
#     actions = ["bedrock-agentcore:GetResourceApiKey"]
#     resources = [
#       "arn:aws:bedrock-agentcore:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:workload-identity-directory/default",
#       aws_bedrockagentcore_gateway.github.workload_identity_details[0].workload_identity_arn,
#       "arn:aws:bedrock-agentcore:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:token-vault/default",
#       aws_bedrockagentcore_api_key_credential_provider.github.credential_provider_arn,
#     ]
#   }

#   statement {
#     sid       = "ReadGitHubPatSecret"
#     effect    = "Allow"
#     actions   = ["secretsmanager:GetSecretValue"]
#     resources = [aws_bedrockagentcore_api_key_credential_provider.github.api_key_secret_arn[0].secret_arn]
#   }
# }

# resource "aws_iam_role_policy" "github_gateway" {
#   name   = "GitHubMcpOutboundAuth"
#   role   = aws_iam_role.github_gateway.id
#   policy = data.aws_iam_policy_document.github_gateway.json
# }

# resource "aws_bedrockagentcore_policy_engine" "github" {
#   name        = "github_gateway"
#   description = "Controls which GitHub tools can be called through the gateway"
# }

# # Anything not permitted here is denied, so all write tools are blocked.
# resource "aws_bedrockagentcore_policy" "github_read_only" {
#   name             = "github_read_only"
#   description      = "Allow Okta users to call only the read-only GitHub tools"
#   policy_engine_id = aws_bedrockagentcore_policy_engine.github.policy_engine_id

#   # The default mode rejects an unconditional permit as "overly permissive".
#   # Schema checks (e.g. unknown tool names) still run.
#   validation_mode = "IGNORE_ALL_FINDINGS"

#   definition {
#     cedar {
#       statement = <<-EOT
#         permit(
#           principal is AgentCore::OAuthUser,
#           action in [
#             AgentCore::Action::"github___get_me"
#           ],
#           resource == AgentCore::Gateway::"${aws_bedrockagentcore_gateway.github.gateway_arn}"
#         )
#         when  {
#             principal.hasTag("groups") && 
#             principal.getTag("groups") like "*mcp-github-read*"
#         };
#       EOT
#     }
#   }

#   # The tools must exist on the gateway before a policy can reference them.
#   depends_on = [aws_bedrockagentcore_gateway_target.github]
# }

# data "aws_iam_policy_document" "github_gateway_policy_engine" {
#   statement {
#     sid       = "GetPolicyEngine"
#     effect    = "Allow"
#     actions   = ["bedrock-agentcore:GetPolicyEngine"]
#     resources = [aws_bedrockagentcore_policy_engine.github.policy_engine_arn]
#   }

#   statement {
#     sid    = "AuthorizeToolCalls"
#     effect = "Allow"
#     actions = [
#       "bedrock-agentcore:AuthorizeAction",
#       "bedrock-agentcore:PartiallyAuthorizeActions",
#     ]
#     resources = [
#       aws_bedrockagentcore_policy_engine.github.policy_engine_arn,
#       # Name pattern instead of the gateway ARN, which would create a cycle.
#       "arn:aws:bedrock-agentcore:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:gateway/github-gateway-*",
#     ]
#   }
# }

# resource "aws_iam_role_policy" "github_gateway_policy_engine" {
#   name   = "GitHubGatewayPolicyEngine"
#   role   = aws_iam_role.github_gateway.id
#   policy = data.aws_iam_policy_document.github_gateway_policy_engine.json
# }
