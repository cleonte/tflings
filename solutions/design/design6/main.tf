module "network" {
  source = "./modules/network"
}

module "app" {
  source = "./modules/app"
}

moved {
  from = terraform_data.network
  to   = module.network.terraform_data.this
}

moved {
  from = terraform_data.app
  to   = module.app.terraform_data.this
}
