# I AM NOT DONE

# TODO: the module asks for six inputs and gives back five outputs, and the
# module uses two of the inputs and this file reads one of the outputs. Keep
# only what is used, in the module (modules/notify/main.tf) and in this call.
module "notify" {
  source      = "./modules/notify"
  name        = "orders"
  env         = "prod"
  owner       = "team-a"
  cost_center = "cc-42"
  region      = "eu"
  tier        = "gold"
}

output "label" {
  value = module.notify.id
}
