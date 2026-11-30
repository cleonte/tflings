variable "name" {
  type = string
}

variable "env" {
  type = string
}

variable "owner" {
  type = string
}

variable "cost_center" {
  type = string
}

variable "region" {
  type = string
}

variable "tier" {
  type = string
}

resource "terraform_data" "this" {
  input = "${var.env}-${var.name}"
}

output "id" {
  value = terraform_data.this.input
}

output "owner" {
  value = var.owner
}

output "cost_center" {
  value = var.cost_center
}

output "region" {
  value = var.region
}

output "everything" {
  value = terraform_data.this
}
