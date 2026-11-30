module "notify" {
  source = "./modules/notify"
  name   = "orders"
  env    = "prod"
}

output "label" {
  value = module.notify.id
}
