variable "store_name" {
  type = string
}

resource "terraform_data" "b" {
  input = "b-${var.store_name}"
}

output "identifier" {
  value = terraform_data.b.input
}
