variable "name" {
  type = string
}

resource "terraform_data" "this" {
  input = "net-${var.name}"
}

output "name" {
  value = terraform_data.this.input
}
