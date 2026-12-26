variable "bucket_name" {
  description = "Globally unique bucket name"
  type        = string
}

variable "versioning" {
  description = "Keep old versions of files?"
  type        = bool
  default     = false
}
