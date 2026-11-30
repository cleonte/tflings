variable "name" {
  type = string
}

resource "terraform_data" "b" {
  input = "b-${var.name}"
}

output "id" {
  value = terraform_data.b.input
}
