variable "name" {
  type    = string
  default = "orders"
}

module "store" {
  source = "./modules/store-b"
  name   = var.name
}

output "store_id" {
  value = module.store.id
}
