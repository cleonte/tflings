# I AM NOT DONE

variable "name" {
  type    = string
  default = "orders"
}

# TODO: this root module does three jobs. Give each its own module, in
# modules/network, modules/database and modules/app, and call them from here:
#   - a module takes what it needs as variables and gives back outputs;
#   - database gets the network name, app gets the database name, from the
#     outputs of the module before it;
#   - nothing but module calls and the output stays in this file.
resource "terraform_data" "network" {
  input = "net-${var.name}"
}

resource "terraform_data" "database" {
  input = "db-${terraform_data.network.input}"
}

resource "terraform_data" "app" {
  input = "app-${terraform_data.database.input}"
}

output "app_name" {
  value = terraform_data.app.input
}
