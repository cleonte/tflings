variable "name" {
  type    = string
  default = "orders"
}

module "store" {
  source = "./modules/memory-store"
  name   = var.name
}

module "app" {
  source   = "./modules/app"
  store_id = module.store.id
}
