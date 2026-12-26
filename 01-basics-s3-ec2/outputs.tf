
output "account_id" {
  description = "AWS account id"
  value       = data.aws_caller_identity.current.account_id
}

output "ami_used" {
  description = "Latest AMI found by the data source"
  value       = var.ami_id
}

output "server_ids" {
  value = aws_instance.web[*].id
}

output "server_public_ips" {
  value = aws_instance.web[*].public_ip
}

output "env_bucket_arns" {
  value = { for name, b in aws_s3_bucket.env_buckets : name => b.arn }
}

output "app_bucket_id" {
  value = module.app_bucket.bucket_id
}

output "assets_bucket_arn" {
  value = module.assets_bucket.bucket_arn
}

output "db_password" {
  value     = var.db_password
  sensitive = true 
}
