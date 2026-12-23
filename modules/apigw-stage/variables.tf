variable "rest_api_id" {
  type        = string
  description = "The ID of the REST API."
}

variable "stage_name" {
  type        = string
  description = "The name of the stage."
}

variable "redeployment_hashes" {
  type        = list(string)
  description = "A list of hashes used to trigger redeployment."
}