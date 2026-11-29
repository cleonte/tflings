variable "name" {
  type    = string
  default = "orders"
}

module "network" {
  source = "./modules/network"
  name   = var.name
}

module "database" {
  source       = "./modules/database"
  network_name = module.network.name
}

module "app" {
  source        = "./modules/app"
  database_name = module.database.name
}

output "app_name" {
  value = module.app.name
}
