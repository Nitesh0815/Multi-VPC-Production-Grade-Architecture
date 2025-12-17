output "db_instance_endpoint" {
  description = "The connection endpoint for the database"
  value       = aws_db_instance.mysql.endpoint
}

output "db_name" {
  value = aws_db_instance.mysql.db_name
}