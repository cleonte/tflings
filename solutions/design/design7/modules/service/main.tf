variable "name" {
  type = string
}

variable "port" {
  type = number
}

resource "terraform_data" "this" {
  input = "${var.name}:${var.port}"
}
