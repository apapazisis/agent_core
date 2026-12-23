terraform {
    source = "${dirname(find_in_parent_folders("root.hcl"))}/modules/apigw-rest-api"
}

