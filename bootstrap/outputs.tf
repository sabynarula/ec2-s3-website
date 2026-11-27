
output "terraform_state_bucket_name" {
  description = "Name of the shared S3 bucket for Terraform state"
  value       = aws_s3_bucket.terraform_state.bucket
}

output "terraform_state_bucket_arn" {
  description = "ARN of the shared Terraform state bucket"
  value       = aws_s3_bucket.terraform_state.arn
}

output "aws_region" {
  description = "AWS region of the Terraform state bucket"
  value       = var.aws_region
}
