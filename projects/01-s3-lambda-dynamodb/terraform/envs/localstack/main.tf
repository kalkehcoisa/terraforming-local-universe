module "dynamodb" {
  source     = "../../modules/dynamodb"
  table_name = var.table_name
}

module "lambda" {
  source              = "../../modules/lambda"
  function_name       = var.function_name
  zip_path            = var.zip_path
  dynamodb_table_name = module.dynamodb.table_name
  dynamodb_table_arn  = module.dynamodb.table_arn
  dynamodb_endpoint   = "http://localhost:4566"
  bucket_arn          = "arn:aws:s3:::${var.bucket_name}"
  aws_region          = "us-east-1"
}

module "s3" {
  source               = "../../modules/s3"
  bucket_name          = var.bucket_name
  lambda_arn           = module.lambda.lambda_arn
  lambda_permission_id = module.lambda.lambda_permission_id
}
