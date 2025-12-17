variable "project_name" {
  type = string
}

variable "db_name" {
  type    = string
  default = "myappdb"
}

variable "db_user" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnets for the DB subnet group"
}

variable "db_sg_id" {
  type        = string
  description = "Security group ID for the database"
}

variable "instance_class" {
  type    = string
  default = "db.t3.micro" # Free tier eligible
}