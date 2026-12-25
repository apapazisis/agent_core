terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/catalog/modules/apigw-route"
}

inputs = {
  path_part              = values.path_part
  http_method            = values.http_method
  operation_name         = values.operation_name
  parent_id              = values.parent_id
  rest_api_id            = values.rest_api_id
  rest_api_execution_arn = values.rest_api_execution_arn
}
