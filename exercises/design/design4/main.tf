# I AM NOT DONE

variable "name" {
  type    = string
  default = "orders"
}

# TODO: this file is right and stays as it is. The module it calls does not keep
# the contract that modules/store-a keeps (see the README): fix modules/store-b.
module "store" {
  source = "./modules/store-b"
  name   = var.name
}

output "store_id" {
  value = module.store.id
}
