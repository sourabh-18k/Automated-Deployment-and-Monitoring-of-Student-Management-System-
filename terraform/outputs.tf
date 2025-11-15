output "s3_bucket_name" {
  description = "Example S3 bucket name"
  value       = aws_s3_bucket.example.id
}

// Module outputs
output "app_public_ip" {
  description = "Public IP of the application server"
  value       = try(module.ec2.app_public_ip, "")
}

output "rds_endpoint" {
  description = "RDS endpoint for Postgres"
  value       = try(module.rds.rds_endpoint, "")
}
