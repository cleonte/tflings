variable "names" {
  type    = list(string)
  default = ["a", "b", "c", "d"]
}

module "network" {
  source = "./modules/network"
  names  = var.names
}
