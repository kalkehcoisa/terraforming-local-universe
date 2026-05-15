resource "aws_dynamodb_table" "file_records" {
  name         = var.table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "file_key"

  attribute {
    name = "file_key"
    type = "S"
  }
}
