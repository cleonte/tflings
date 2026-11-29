# I AM NOT DONE

variable "names" {
  type    = list(string)
  default = ["a", "b", "c", "d"]
}

# TODO: the fix is not in this file but in the module: see modules/network/main.tf.
# Adding a subnet should mean adding a name to the list above, and nothing else.
module "network" {
  source = "./modules/network"
  names  = var.names
}
