variable "project_name" {
  type = string
}

variable "vpc_id" {
  type        = string
  description = "The ID of the VPC where security groups will be created"
}