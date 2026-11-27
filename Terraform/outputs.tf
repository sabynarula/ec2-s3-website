
output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "ec2_public_ip" {
  description = "Public IP address of EC2"
  value       = aws_instance.web.public_ip
}

output "website_url" {
  description = "Website URL"
  value       = "http://${aws_instance.web.public_dns}"
}

output "s3_bucket_name" {
  description = "Private application S3 bucket"
  value       = aws_s3_bucket.website.bucket
}

output "iam_role_name" {
  description = "EC2 IAM role"
  value       = aws_iam_role.ec2_role.name
}
