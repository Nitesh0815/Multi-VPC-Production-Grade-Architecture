# 1. Build Networking
module "vpc" {
  source             = "../modules/vpc"
  project_name       = var.project_name
  vpc_cidr           = var.vpc_cidr
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  availability_zones = var.availability_zones
}

# 2. Build Security Groups
module "security" {
  source       = "../modules/security"
  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
}

# 3. Build Database
module "database" {
  source             = "../modules/database"
  project_name       = var.project_name
  private_subnet_ids = module.vpc.private_subnet_ids
  db_sg_id           = module.security.db_sg_id
  db_password        = var.db_password
}

# 4. Build Compute (ALB + ASG)
module "compute" {
  source          = "../modules/compute"
  project_name    = var.project_name
  vpc_id          = module.vpc.vpc_id
  public_subnets  = module.vpc.public_subnet_ids
  private_subnets = module.vpc.private_subnet_ids
  alb_sg_id       = module.security.alb_sg_id
  app_sg_id       = module.security.app_sg_id
  bastion_sg_id   = module.security.bastion_sg_id
  ami_id          = var.ami_id
  key_name        = var.key_name
}