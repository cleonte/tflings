variable "name" {
  type = string
}

resource "terraform_data" "memory" {
  input = "memory-${var.name}"
}

output "id" {
  value = terraform_data.memory.input
}
