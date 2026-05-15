variable "bucket_name" {
  type    = string
  default = "uploads-bucket"
}

variable "function_name" {
  type    = string
  default = "file-processor"
}

variable "table_name" {
  type    = string
  default = "file-records"
}

variable "zip_path" {
  type    = string
  default = "../../../dist/lambda.zip"
}
