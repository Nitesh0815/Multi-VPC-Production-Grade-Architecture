variable "region" {
  default = "us-east-1"
}
variable "project_name" {}

variable "vpc_cidr" {}

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "availability_zones" {
  type = list(string)
}

variable "db_password" {
  sensitive = true
}

variable "ami_id" {}

variable "key_name" {
  description = "The name of the existing AWS Key Pair"
  type        = string
}