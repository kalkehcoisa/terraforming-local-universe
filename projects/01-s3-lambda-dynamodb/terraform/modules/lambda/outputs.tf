output "lambda_arn" {
  value = aws_lambda_function.processor.arn
}

output "lambda_permission_id" {
  value = aws_lambda_permission.allow_s3.id
}
