module "web" {
  source = "./modules/service"
  name   = "web"
  port   = 80
}

module "api" {
  source = "./modules/service"
  name   = "api"
  port   = 8080
}

module "worker" {
  source = "./modules/service"
  name   = "worker"
  port   = 9000
}
