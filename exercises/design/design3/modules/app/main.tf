variable "name" {
  type = string
}

# The app builds its own store, so it can never use another one.
module "store" {
  source = "../disk-store"
  name   = var.name
}

resource "terraform_data" "this" {
  input = "app-on-${module.store.id}"
}
