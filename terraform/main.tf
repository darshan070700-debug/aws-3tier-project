module "network" {
  source       = "./modules/network"
  project_name = var.project_name
}

module "security" {
  source       = "./modules/security"
  project_name = var.project_name
  vpc_id       = module.network.vpc_id
}

module "compute" {
  source                    = "./modules/compute"
  project_name              = var.project_name
  vpc_id                    = module.network.vpc_id
  public_subnet_ids         = module.network.public_subnet_ids
  private_app_subnet_ids    = module.network.private_app_subnet_ids
  alb_sg_id                 = module.security.alb_sg_id
  app_sg_id                 = module.security.app_sg_id
  app_instance_profile_name = module.security.app_instance_profile_name
}

module "database" {
  source                = "./modules/database"
  project_name          = var.project_name
  private_db_subnet_ids = module.network.private_db_subnet_ids
  db_sg_id              = module.security.db_sg_id
  db_username           = module.security.db_username
  db_password           = module.security.db_password
}
