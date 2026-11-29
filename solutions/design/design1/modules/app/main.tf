variable "database_name" {
  type = string
}

resource "terraform_data" "this" {
  input = "app-${var.database_name}"
}

output "name" {
  value = terraform_data.this.input
}
