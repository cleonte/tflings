variable "name" {
  type = string
}

variable "env" {
  type = string
}

resource "terraform_data" "this" {
  input = "${var.env}-${var.name}"
}

output "id" {
  value = terraform_data.this.input
}
