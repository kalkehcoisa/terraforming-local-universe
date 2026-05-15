variable "bucket_name" {
  type = string
}

variable "lambda_arn" {
  type = string
}

variable "lambda_permission_id" {
  description = "Ensures Lambda permission exists before S3 notification"
  type        = string
}
