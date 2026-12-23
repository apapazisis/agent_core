variable "name" {
  type = string
}

variable "description" {
  type = string
}

variable "stage_name" {
  type = string
}

variable "triggers" {
  type = map(string)
  default = {}
}