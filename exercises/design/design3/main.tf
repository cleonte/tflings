# I AM NOT DONE

variable "name" {
  type    = string
  default = "orders"
}

# TODO: the app chooses its own store, deep inside modules/app/main.tf. Turn
# that around: build the store here, in the root, with the module in
# modules/memory-store (same inputs and outputs as modules/disk-store), and
# hand its id to the app as an input called store_id.
module "app" {
  source = "./modules/app"
  name   = var.name
}
