
variable "aws_region" {
  description = "AWS region for the Terraform backend"
  type        = string
  default     = "us-east-1"
}

variable "state_bucket_prefix" {
  description = "Prefix for the shared Terraform state bucket"
  type        = string
  default     = "terraform-state"
}
