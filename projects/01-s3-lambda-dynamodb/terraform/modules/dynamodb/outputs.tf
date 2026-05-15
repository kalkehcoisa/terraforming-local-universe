output "table_name" {
  value = aws_dynamodb_table.file_records.name
}

output "table_arn" {
  value = aws_dynamodb_table.file_records.arn
}
