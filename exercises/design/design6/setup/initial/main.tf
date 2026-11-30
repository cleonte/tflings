resource "terraform_data" "network" {
  input = "net-orders"
}

resource "terraform_data" "app" {
  input = "app-net-orders"
}
