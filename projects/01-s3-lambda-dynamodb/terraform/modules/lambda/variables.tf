variable "function_name" {
  type = string
}

variable "zip_path" {
  type = string
}

variable "dynamodb_table_name" {
  type = string
}

variable "dynamodb_table_arn" {
  type = string
}

variable "dynamodb_endpoint" {
  type    = string
  default = ""
}

variable "bucket_arn" {
  type = string
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}
