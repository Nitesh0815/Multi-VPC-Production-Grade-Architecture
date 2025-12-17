variable "project_name" { 
    type = string 
}
variable "vpc_id" { 
    type = string 
}

# Networking
variable "public_subnets" { 
    type = list(string) 
}

variable "private_subnets" { 
    type = list(string) 
}

# Security Groups
variable "alb_sg_id" { 
    type = string 
}

variable "app_sg_id" { 
    type = string 
}

variable "bastion_sg_id" { 
    type = string 
}

# Instance Settings
variable "instance_type" { 
  type    = string
  default = "t3.micro" 
}

variable "ami_id" {
  type        = string
  description = "AMI for the app servers (e.g., Amazon Linux 2)"
}

variable "key_name" {
  type        = string
  description = "The name of the existing AWS Key Pair (e.g., Web-Server-Key)"
}