# INPUTS: the blanks to fill in

variable "region" {
  description = "AWS region to build in"
  type        = string
  default     = "ap-south-1" # Mumbai
}

variable "project_name" {
  description = "Short project name, used in resource names (lowercase letters, numbers, hyphens)"
  type        = string
  default     = "tfpractice"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 size"
  type        = string
  default     = "t3.micro"
}

variable "server_count" {
  description = "How many EC2 servers (count)"
  type        = number
  default     = 1
}

variable "bucket_names" {
  description = "Names for the for_each buckets"
  type        = list(string)
  default     = ["logs", "backup"]
}

# sensitive = true hides the value in terminal
variable "db_password" {
  description = "Example secret (not used by any resource)"
  type        = string
  default     = "change-me"
  sensitive   = true
}

variable "ami_id" {
  description = "AMI id (hardcoded because the account's SCP blocks ec2:DescribeImages)"
  type        = string
  default     = "ami-0261755bbcb8c4a84"
}
