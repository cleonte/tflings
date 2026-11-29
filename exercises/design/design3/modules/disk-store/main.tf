variable "name" {
  type = string
}

resource "terraform_data" "disk" {
  input = "disk-${var.name}"
}

output "id" {
  value = terraform_data.disk.input
}
