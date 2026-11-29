variable "network_name" {
  type = string
}

resource "terraform_data" "this" {
  input = "db-${var.network_name}"
}

output "name" {
  value = terraform_data.this.input
}
